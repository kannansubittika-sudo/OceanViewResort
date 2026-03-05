<%@ page import="java.time.LocalDate,java.time.LocalTime,java.time.format.DateTimeFormatter" %>

<%
    // Dynamic Greeting
    LocalTime now = LocalTime.now();
    String greeting;

    if(now.getHour() < 12){
        greeting = "Good Morning";
    } else if(now.getHour() < 17){
        greeting = "Good Afternoon";
    } else {
        greeting = "Good Evening";
    }

    // Dynamic Date
    LocalDate today = LocalDate.now();
    DateTimeFormatter formatter = DateTimeFormatter.ofPattern("EEEE, dd MMMM yyyy");
    String formattedDate = today.format(formatter);
%>






<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        :root {
            --ocean-deep: #0a1628;
            --ocean-mid: #0d2240;
            --ocean-panel: #0f2847;
            --ocean-card: rgba(13, 34, 64, 0.75);
            --teal: #00c5b3;
            --teal-dim: rgba(0, 197, 179, 0.12);
            --teal-glow: rgba(0, 197, 179, 0.25);
            --gold: #c9a84c;
            --gold-dim: rgba(201, 168, 76, 0.15);
            --coral: #ff6b6b;
            --coral-dim: rgba(255, 107, 107, 0.12);
            --sky: #4fc3f7;
            --sky-dim: rgba(79, 195, 247, 0.12);
            --white: #f0f4f8;
            --muted: rgba(240, 244, 248, 0.45);
            --border: rgba(0, 197, 179, 0.1);
            --sidebar-w: 260px;
        }

        body {
            font-family: 'Jost', sans-serif;
            background: var(--ocean-deep);
            color: var(--white);
            min-height: 100vh;
            display: flex;
            overflow-x: hidden;
        }

        /* ?? Background ?? */
        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background:
                radial-gradient(ellipse 70% 50% at 10% 90%, rgba(0,100,160,0.2) 0%, transparent 55%),
                radial-gradient(ellipse 50% 40% at 90% 10%, rgba(0,197,179,0.08) 0%, transparent 50%);
            pointer-events: none;
            z-index: 0;
        }

        .grid-bg {
            position: fixed;
            inset: 0;
            background-image:
                linear-gradient(rgba(0,197,179,0.025) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0,197,179,0.025) 1px, transparent 1px);
            background-size: 50px 50px;
            z-index: 0;
            pointer-events: none;
        }

        /* ?? Sidebar ?? */
        .sidebar {
            position: fixed;
            left: 0; top: 0; bottom: 0;
            width: var(--sidebar-w);
            background: rgba(10, 22, 40, 0.9);
            backdrop-filter: blur(20px);
            border-right: 1px solid var(--border);
            z-index: 100;
            display: flex;
            flex-direction: column;
            padding: 0;
        }

        .sidebar-brand {
            padding: 32px 24px 28px;
            border-bottom: 1px solid var(--border);
        }

        .brand-row {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .brand-ico {
            width: 42px; height: 42px;
            background: linear-gradient(135deg, var(--teal), #0099cc);
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            flex-shrink: 0;
            box-shadow: 0 4px 16px rgba(0,197,179,0.3);
        }

        .brand-ico svg { width: 22px; height: 22px; fill: white; }

        .brand-text-small {
            font-family: 'Cormorant Garamond', serif;
            font-size: 10px;
            letter-spacing: 0.2em;
            text-transform: uppercase;
            color: var(--teal);
        }

        .brand-text-big {
            font-family: 'Cormorant Garamond', serif;
            font-size: 17px;
            font-weight: 400;
            color: var(--white);
            margin-top: 2px;
        }

        .sidebar-nav {
            flex: 1;
            padding: 20px 14px;
            display: flex;
            flex-direction: column;
            gap: 4px;
        }

        .nav-section-label {
            font-size: 10px;
            letter-spacing: 0.2em;
            text-transform: uppercase;
            color: rgba(240,244,248,0.25);
            padding: 16px 10px 8px;
        }

        .nav-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 11px 14px;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.25s;
            text-decoration: none;
            color: var(--muted);
            font-size: 14px;
            font-weight: 400;
            letter-spacing: 0.02em;
            position: relative;
        }

        .nav-item svg { width: 17px; height: 17px; flex-shrink: 0; }

        .nav-item:hover {
            background: var(--teal-dim);
            color: var(--white);
        }

        .nav-item.active {
            background: var(--teal-dim);
            color: var(--teal);
            font-weight: 500;
        }

        .nav-item.active::before {
            content: '';
            position: absolute;
            left: 0; top: 20%; bottom: 20%;
            width: 3px;
            background: var(--teal);
            border-radius: 0 2px 2px 0;
        }

        .nav-badge {
            margin-left: auto;
            background: var(--teal);
            color: var(--ocean-deep);
            font-size: 10px;
            font-weight: 700;
            padding: 2px 7px;
            border-radius: 20px;
        }

        .sidebar-footer {
            padding: 20px 14px 28px;
            border-top: 1px solid var(--border);
        }

        .user-card {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 12px;
            border-radius: 10px;
            background: rgba(255,255,255,0.04);
            border: 1px solid var(--border);
        }

        .user-avatar {
            width: 36px; height: 36px;
            border-radius: 10px;
            background: linear-gradient(135deg, var(--gold), #e67e22);
            display: flex; align-items: center; justify-content: center;
            font-family: 'Cormorant Garamond', serif;
            font-size: 16px;
            font-weight: 600;
            color: white;
            flex-shrink: 0;
        }

        .user-info { flex: 1; min-width: 0; }
        .user-name { font-size: 13px; font-weight: 500; color: var(--white); }
        .user-role { font-size: 11px; color: var(--muted); }

        .logout-btn {
            color: var(--muted);
            cursor: pointer;
            transition: color 0.2s;
            background: none;
            border: none;
            padding: 0;
        }
        .logout-btn:hover { color: var(--coral); }

        /* ?? Main Content ?? */
        .main {
            margin-left: var(--sidebar-w);
            flex: 1;
            position: relative;
            z-index: 1;
            min-height: 100vh;
        }

        /* ?? Top Bar ?? */
        .topbar {
            position: sticky;
            top: 0;
            background: rgba(10, 22, 40, 0.85);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid var(--border);
            padding: 0 36px;
            height: 68px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            z-index: 50;
        }

        .topbar-left h1 {
            font-family: 'Cormorant Garamond', serif;
            font-size: 22px;
            font-weight: 400;
            color: var(--white);
        }

        .topbar-left p {
            font-size: 12px;
            color: var(--muted);
            margin-top: 1px;
            letter-spacing: 0.03em;
        }

        .topbar-right {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .search-box {
            display: flex;
            align-items: center;
            gap: 8px;
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--border);
            border-radius: 10px;
            padding: 8px 14px;
            width: 220px;
            transition: border-color 0.3s;
        }
        .search-box:focus-within { border-color: rgba(0,197,179,0.35); }
        .search-box svg { color: var(--muted); width: 15px; height: 15px; flex-shrink: 0; }
        .search-box input {
            background: none;
            border: none;
            outline: none;
            color: var(--white);
            font-family: 'Jost', sans-serif;
            font-size: 13px;
            width: 100%;
        }
        .search-box input::placeholder { color: rgba(240,244,248,0.25); }

        .icon-btn {
            width: 38px; height: 38px;
            border-radius: 10px;
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--border);
            display: flex; align-items: center; justify-content: center;
            cursor: pointer;
            color: var(--muted);
            transition: all 0.25s;
            position: relative;
        }
        .icon-btn:hover { background: var(--teal-dim); color: var(--teal); border-color: var(--teal-glow); }
        .icon-btn svg { width: 17px; height: 17px; }

        .notif-dot {
            position: absolute;
            top: 7px; right: 7px;
            width: 7px; height: 7px;
            border-radius: 50%;
            background: var(--coral);
            border: 1.5px solid var(--ocean-deep);
        }

        /* ?? Page Content ?? */
        .content {
            padding: 32px 36px 48px;
        }

        /* ?? Stats Row ?? */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 28px;
        }

        .stat-card {
            background: var(--ocean-card);
            backdrop-filter: blur(16px);
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 24px;
            position: relative;
            overflow: hidden;
            animation: fadeUp 0.6s cubic-bezier(0.16,1,0.3,1) forwards;
            opacity: 0;
            transform: translateY(20px);
        }

        .stat-card:nth-child(1) { animation-delay: 0.05s; }
        .stat-card:nth-child(2) { animation-delay: 0.12s; }
        .stat-card:nth-child(3) { animation-delay: 0.19s; }
        .stat-card:nth-child(4) { animation-delay: 0.26s; }

        @keyframes fadeUp {
            to { opacity: 1; transform: translateY(0); }
        }

        .stat-card::after {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 2px;
            border-radius: 16px 16px 0 0;
        }

        .stat-card.teal::after { background: linear-gradient(90deg, var(--teal), transparent); }
        .stat-card.gold::after { background: linear-gradient(90deg, var(--gold), transparent); }
        .stat-card.coral::after { background: linear-gradient(90deg, var(--coral), transparent); }
        .stat-card.sky::after { background: linear-gradient(90deg, var(--sky), transparent); }

        .stat-icon {
            width: 44px; height: 44px;
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            margin-bottom: 16px;
        }

        .stat-icon.teal { background: var(--teal-dim); color: var(--teal); }
        .stat-icon.gold { background: var(--gold-dim); color: var(--gold); }
        .stat-icon.coral { background: var(--coral-dim); color: var(--coral); }
        .stat-icon.sky { background: var(--sky-dim); color: var(--sky); }
        .stat-icon svg { width: 22px; height: 22px; }

        .stat-value {
            font-family: 'Cormorant Garamond', serif;
            font-size: 36px;
            font-weight: 600;
            color: var(--white);
            line-height: 1;
            margin-bottom: 6px;
        }

        .stat-label {
            font-size: 12px;
            color: var(--muted);
            letter-spacing: 0.05em;
            text-transform: uppercase;
        }

        .stat-change {
            position: absolute;
            top: 20px; right: 20px;
            font-size: 11px;
            padding: 3px 8px;
            border-radius: 20px;
            font-weight: 500;
        }
        .stat-change.up { background: rgba(0,197,179,0.15); color: var(--teal); }
        .stat-change.down { background: rgba(255,107,107,0.15); color: var(--coral); }

        /* ?? Mid Row ?? */
        .mid-grid {
            display: grid;
            grid-template-columns: 1fr 340px;
            gap: 20px;
            margin-bottom: 28px;
        }

        /* ?? Panel ?? */
        .panel {
            background: var(--ocean-card);
            backdrop-filter: blur(16px);
            border: 1px solid var(--border);
            border-radius: 16px;
            overflow: hidden;
            animation: fadeUp 0.6s cubic-bezier(0.16,1,0.3,1) forwards;
            opacity: 0;
            transform: translateY(20px);
        }

        .panel:nth-child(1) { animation-delay: 0.3s; }
        .panel:nth-child(2) { animation-delay: 0.38s; }

        .panel-header {
            padding: 20px 24px;
            border-bottom: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .panel-title {
            font-family: 'Cormorant Garamond', serif;
            font-size: 18px;
            font-weight: 400;
            color: var(--white);
        }

        .panel-subtitle {
            font-size: 12px;
            color: var(--muted);
            margin-top: 2px;
        }

        .panel-action {
            font-size: 12px;
            color: var(--teal);
            cursor: pointer;
            letter-spacing: 0.05em;
            text-decoration: none;
            transition: opacity 0.2s;
        }
        .panel-action:hover { opacity: 0.7; }

        /* ?? Reservations Table ?? */
        .table-wrap { overflow-x: auto; }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead th {
            padding: 12px 20px;
            font-size: 10px;
            font-weight: 600;
            letter-spacing: 0.15em;
            text-transform: uppercase;
            color: rgba(240,244,248,0.3);
            text-align: left;
            border-bottom: 1px solid var(--border);
        }

        tbody tr {
            border-bottom: 1px solid rgba(0,197,179,0.05);
            transition: background 0.2s;
            cursor: pointer;
        }

        tbody tr:hover { background: rgba(0,197,179,0.04); }
        tbody tr:last-child { border-bottom: none; }

        tbody td {
            padding: 14px 20px;
            font-size: 13px;
            color: var(--white);
            vertical-align: middle;
        }

        .guest-cell { display: flex; align-items: center; gap: 10px; }

        .guest-ava {
            width: 32px; height: 32px;
            border-radius: 8px;
            display: flex; align-items: center; justify-content: center;
            font-family: 'Cormorant Garamond', serif;
            font-size: 14px;
            font-weight: 600;
            flex-shrink: 0;
        }

        .guest-name { font-size: 13px; font-weight: 500; }
        .guest-id { font-size: 11px; color: var(--muted); }

        .badge {
            display: inline-block;
            padding: 3px 10px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 500;
            letter-spacing: 0.04em;
        }

        .badge-confirmed { background: var(--teal-dim); color: var(--teal); }
        .badge-pending { background: var(--gold-dim); color: var(--gold); }
        .badge-checkout { background: var(--coral-dim); color: var(--coral); }
        .badge-checkin { background: var(--sky-dim); color: var(--sky); }

        .room-pill {
            background: rgba(255,255,255,0.06);
            border: 1px solid rgba(255,255,255,0.08);
            padding: 3px 10px;
            border-radius: 6px;
            font-size: 12px;
            color: var(--muted);
        }

        /* ?? Occupancy Panel ?? */
        .occ-body { padding: 24px; }

        .occ-donut-wrap {
            position: relative;
            width: 140px; height: 140px;
            margin: 0 auto 20px;
        }

        .occ-donut-wrap svg { width: 140px; height: 140px; transform: rotate(-90deg); }

        .donut-bg { fill: none; stroke: rgba(255,255,255,0.06); stroke-width: 14; }
        .donut-fill { fill: none; stroke-width: 14; stroke-linecap: round; transition: stroke-dasharray 1s ease; }
        .donut-teal { stroke: var(--teal); stroke-dasharray: 260 400; }
        .donut-gold { stroke: var(--gold); stroke-dasharray: 80 400; }
        .donut-coral { stroke: var(--coral); stroke-dasharray: 30 400; }

        .occ-center {
            position: absolute;
            top: 50%; left: 50%;
            transform: translate(-50%, -50%);
            text-align: center;
        }

        .occ-pct {
            font-family: 'Cormorant Garamond', serif;
            font-size: 30px;
            font-weight: 600;
            color: var(--white);
            line-height: 1;
        }

        .occ-pct-label {
            font-size: 10px;
            color: var(--muted);
            letter-spacing: 0.1em;
            text-transform: uppercase;
        }

        .occ-legend { display: flex; flex-direction: column; gap: 10px; }

        .legend-item { display: flex; align-items: center; justify-content: space-between; }

        .legend-left { display: flex; align-items: center; gap: 8px; }

        .legend-dot { width: 8px; height: 8px; border-radius: 50%; flex-shrink: 0; }

        .legend-label { font-size: 12px; color: var(--muted); }

        .legend-val { font-size: 13px; font-weight: 500; color: var(--white); }

        .legend-bar-wrap {
            height: 3px;
            background: rgba(255,255,255,0.06);
            border-radius: 2px;
            margin-top: 12px;
            margin-bottom: 4px;
            overflow: hidden;
        }

        .legend-bar { height: 100%; border-radius: 2px; }

        /* ?? Bottom Row ?? */
        .bottom-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        /* ?? Quick Actions ?? */
        .actions-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            padding: 20px;
        }

        .action-card {
            border: 1px solid var(--border);
            border-radius: 12px;
            padding: 18px 16px;
            cursor: pointer;
            transition: all 0.25s;
            text-decoration: none;
            display: block;
            background: rgba(255,255,255,0.02);
        }

        .action-card:hover {
            background: var(--teal-dim);
            border-color: var(--teal-glow);
            transform: translateY(-2px);
        }

        .action-card:hover .action-icon { background: var(--teal); color: var(--ocean-deep); }

        .action-icon {
            width: 38px; height: 38px;
            border-radius: 10px;
            background: rgba(255,255,255,0.06);
            display: flex; align-items: center; justify-content: center;
            margin-bottom: 12px;
            color: var(--teal);
            transition: all 0.25s;
        }

        .action-icon svg { width: 18px; height: 18px; }

        .action-name { font-size: 13px; font-weight: 500; color: var(--white); margin-bottom: 3px; }
        .action-desc { font-size: 11px; color: var(--muted); }

        /* ?? Activity Feed ?? */
        .activity-list { padding: 8px 0; }

        .activity-item {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            padding: 14px 24px;
            border-bottom: 1px solid rgba(0,197,179,0.05);
            transition: background 0.2s;
        }

        .activity-item:last-child { border-bottom: none; }
        .activity-item:hover { background: rgba(0,197,179,0.03); }

        .activity-dot {
            width: 8px; height: 8px;
            border-radius: 50%;
            flex-shrink: 0;
            margin-top: 5px;
        }

        .activity-text { font-size: 13px; color: var(--white); line-height: 1.5; }
        .activity-text span { color: var(--teal); font-weight: 500; }
        .activity-time { font-size: 11px; color: var(--muted); margin-top: 2px; }

        /* ?? Scrollbar ?? */
        ::-webkit-scrollbar { width: 4px; height: 4px; }
        ::-webkit-scrollbar-track { background: transparent; }
        ::-webkit-scrollbar-thumb { background: rgba(0,197,179,0.2); border-radius: 2px; }

        /* ?? Bottom panel animation ?? */
        .bottom-grid .panel:nth-child(1) { animation-delay: 0.45s; }
        .bottom-grid .panel:nth-child(2) { animation-delay: 0.52s; }
    </style>
</head>
<body>
<div class="grid-bg"></div>

<!-- ?? Sidebar ?? -->
<aside class="sidebar">
    <div class="sidebar-brand">
        <div class="brand-row">
            <div class="brand-ico">
                <svg viewBox="0 0 24 24"><path d="M2 19c1.5 0 2.5-1 4-1s2.5 1 4 1 2.5-1 4-1 2.5 1 4 1v2c-1.5 0-2.5-1-4-1s-2.5 1-4 1-2.5-1-4-1-2.5 1-4 1v-2zm0-4c1.5 0 2.5-1 4-1s2.5 1 4 1 2.5-1 4-1 2.5 1 4 1v2c-1.5 0-2.5-1-4-1s-2.5 1-4 1-2.5-1-4-1-2.5 1-4 1v-2zm8-9l2-2 2 2 3-3 1.4 1.4L15 9.8l-3-3-3 3-1.4-1.4L10 6z"/></svg>
            </div>
            <div>
                <div class="brand-text-small">Ocean View</div>
                <div class="brand-text-big">Resort</div>
            </div>
        </div>
    </div>

    <nav class="sidebar-nav">
        <div class="nav-section-label">Main</div>

        <a href="dashboard.jsp" class="nav-item active">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/></svg>
            Dashboard
        </a>

        <a href="reservations.jsp" class="nav-item">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M8 2v4M16 2v4M3 10h18M5 4h14a2 2 0 012 2v14a2 2 0 01-2 2H5a2 2 0 01-2-2V6a2 2 0 012-2z"/></svg>
            Reservations
            <span class="nav-badge">12</span>
        </a>

        <a href="addReservation.jsp" class="nav-item">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="16"/><line x1="8" y1="12" x2="16" y2="12"/></svg>
            New Reservation
        </a>

        <a href="guests.jsp" class="nav-item">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
            Guests
        </a>

        <a href="rooms.jsp" class="nav-item">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 9l9-7 9 7v11a2 2 0 01-2 2H5a2 2 0 01-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
            Rooms
        </a>

        <div class="nav-section-label">Finance</div>

        <a href="billing.jsp" class="nav-item">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>
            Billing
        </a>

        <a href="reports.jsp" class="nav-item">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>
            Reports
        </a>

        <div class="nav-section-label">System</div>

        <a href="help.jsp" class="nav-item">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
            Help
        </a>
    </nav>

    <div class="sidebar-footer">
        <div class="user-card">
            <div class="user-avatar">A</div>
            <div class="user-info">
                <div class="user-name">Admin</div>
                <div class="user-role">Resort Manager</div>
            </div>
            <button class="logout-btn" onclick="window.location='logout'" title="Logout">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M9 21H5a2 2 0 01-2-2V5a2 2 0 012-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/>
                </svg>
            </button>
        </div>
    </div>
</aside>

<!-- ?? Main ?? -->
<main class="main">
    <!-- Top Bar -->
    <div class="topbar">
        <div class="topbar-left">
            <div class="topbar-left">
    <h1>Good Morning, Admin ?</h1>
    
    <!-- REPLACE ONLY THIS LINE -->
    <p><%= formattedDate %> · Ocean View Resort, Galle</p>
</div>
        </div>
        <div class="topbar-right">
            <div class="search-box">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
                <input type="text" placeholder="Search reservations?">
            </div>
            <div class="icon-btn">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.73 21a2 2 0 0 1-3.46 0"/></svg>
                <div class="notif-dot"></div>
            </div>
            <div class="icon-btn">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="8" r="4"/><path d="M4 20c0-4 3.6-7 8-7s8 3 8 7"/></svg>
            </div>
        </div>
    </div>

    <div class="content">

        <!-- Stats -->
        <div class="stats-grid">
            <div class="stat-card teal">
                <div class="stat-icon teal">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M8 2v4M16 2v4M3 10h18M5 4h14a2 2 0 012 2v14a2 2 0 01-2 2H5a2 2 0 01-2-2V6a2 2 0 012-2z"/></svg>
                </div>
                <div class="stat-value">142</div>
                <div class="stat-label">Total Reservations</div>
                <div class="stat-change up">? 8%</div>
            </div>

            <div class="stat-card gold">
                <div class="stat-icon gold">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 9l9-7 9 7v11a2 2 0 01-2 2H5a2 2 0 01-2-2z"/></svg>
                </div>
                <div class="stat-value">38</div>
                <div class="stat-label">Occupied Rooms</div>
                <div class="stat-change up">? 4%</div>
            </div>

            <div class="stat-card coral">
                <div class="stat-icon coral">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/></svg>
                </div>
                <div class="stat-value">7</div>
                <div class="stat-label">Check-outs Today</div>
                <div class="stat-change down">? 2%</div>
            </div>

            <div class="stat-card sky">
                <div class="stat-icon sky">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="12" y1="1" x2="12" y2="23"/><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"/></svg>
                </div>
                <div class="stat-value">Rs.284K</div>
                <div class="stat-label">Revenue This Month</div>
                <div class="stat-change up">? 15%</div>
            </div>
        </div>

        <!-- Mid Row -->
        <div class="mid-grid">
            <!-- Reservations Table -->
            <div class="panel">
                <div class="panel-header">
                    <div>
                        <div class="panel-title">Recent Reservations</div>
                        <div class="panel-subtitle">Latest booking activity</div>
                    </div>
                    <a href="reservations.jsp" class="panel-action">View all ?</a>
                </div>
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Guest</th>
                                <th>Room</th>
                                <th>Check-in</th>
                                <th>Check-out</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td>
                                    <div class="guest-cell">
                                        <div class="guest-ava" style="background:linear-gradient(135deg,#00c5b3,#0099cc)">K</div>
                                        <div>
                                            <div class="guest-name">Kavinda Perera</div>
                                            <div class="guest-id">#RES-0042</div>
                                        </div>
                                    </div>
                                </td>
                                <td><span class="room-pill">Ocean Suite 201</span></td>
                                <td style="color:var(--muted);font-size:12px">22 Feb 2026</td>
                                <td style="color:var(--muted);font-size:12px">26 Feb 2026</td>
                                <td><span class="badge badge-checkin">Check-in</span></td>
                            </tr>
                            <tr>
                                <td>
                                    <div class="guest-cell">
                                        <div class="guest-ava" style="background:linear-gradient(135deg,#c9a84c,#e67e22)">N</div>
                                        <div>
                                            <div class="guest-name">Nilufar Silva</div>
                                            <div class="guest-id">#RES-0041</div>
                                        </div>
                                    </div>
                                </td>
                                <td><span class="room-pill">Beachfront 105</span></td>
                                <td style="color:var(--muted);font-size:12px">20 Feb 2026</td>
                                <td style="color:var(--muted);font-size:12px">23 Feb 2026</td>
                                <td><span class="badge badge-confirmed">Confirmed</span></td>
                            </tr>
                            <tr>
                                <td>
                                    <div class="guest-cell">
                                        <div class="guest-ava" style="background:linear-gradient(135deg,#ff6b6b,#c0392b)">R</div>
                                        <div>
                                            <div class="guest-name">Ravi Mendis</div>
                                            <div class="guest-id">#RES-0040</div>
                                        </div>
                                    </div>
                                </td>
                                <td><span class="room-pill">Garden View 312</span></td>
                                <td style="color:var(--muted);font-size:12px">18 Feb 2026</td>
                                <td style="color:var(--muted);font-size:12px">22 Feb 2026</td>
                                <td><span class="badge badge-checkout">Check-out</span></td>
                            </tr>
                            <tr>
                                <td>
                                    <div class="guest-cell">
                                        <div class="guest-ava" style="background:linear-gradient(135deg,#4fc3f7,#0288d1)">A</div>
                                        <div>
                                            <div class="guest-name">Amara Jayasinghe</div>
                                            <div class="guest-id">#RES-0039</div>
                                        </div>
                                    </div>
                                </td>
                                <td><span class="room-pill">Deluxe 418</span></td>
                                <td style="color:var(--muted);font-size:12px">24 Feb 2026</td>
                                <td style="color:var(--muted);font-size:12px">28 Feb 2026</td>
                                <td><span class="badge badge-pending">Pending</span></td>
                            </tr>
                            <tr>
                                <td>
                                    <div class="guest-cell">
                                        <div class="guest-ava" style="background:linear-gradient(135deg,#a29bfe,#6c5ce7)">S</div>
                                        <div>
                                            <div class="guest-name">Sandul Fernando</div>
                                            <div class="guest-id">#RES-0038</div>
                                        </div>
                                    </div>
                                </td>
                                <td><span class="room-pill">Ocean Suite 203</span></td>
                                <td style="color:var(--muted);font-size:12px">25 Feb 2026</td>
                                <td style="color:var(--muted);font-size:12px">01 Mar 2026</td>
                                <td><span class="badge badge-confirmed">Confirmed</span></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Occupancy Donut -->
            <div class="panel">
                <div class="panel-header">
                    <div>
                        <div class="panel-title">Room Occupancy</div>
                        <div class="panel-subtitle">Live status today</div>
                    </div>
                </div>
                <div class="occ-body">
                    <div class="occ-donut-wrap">
                        <svg viewBox="0 0 140 140">
                            <circle class="donut-bg" cx="70" cy="70" r="54"/>
                            <!-- Occupied: 65% -->
                            <circle class="donut-fill donut-teal" cx="70" cy="70" r="54" stroke-dasharray="220 340"/>
                            <!-- Maintenance: 10% -->
                            <circle class="donut-fill donut-gold" cx="70" cy="70" r="54" stroke-dasharray="34 340" stroke-dashoffset="-220"/>
                            <!-- Checkout: 5% -->
                            <circle class="donut-fill donut-coral" cx="70" cy="70" r="54" stroke-dasharray="17 340" stroke-dashoffset="-254"/>
                        </svg>
                        <div class="occ-center">
                            <div class="occ-pct">75%</div>
                            <div class="occ-pct-label">Occupied</div>
                        </div>
                    </div>

                    <div class="occ-legend">
                        <div class="legend-item">
                            <div class="legend-left">
                                <div class="legend-dot" style="background:var(--teal)"></div>
                                <div class="legend-label">Occupied</div>
                            </div>
                            <div class="legend-val">38 rooms</div>
                        </div>
                        <div class="legend-bar-wrap">
                            <div class="legend-bar" style="width:75%;background:var(--teal);opacity:0.6"></div>
                        </div>

                        <div class="legend-item">
                            <div class="legend-left">
                                <div class="legend-dot" style="background:var(--sky)"></div>
                                <div class="legend-label">Available</div>
                            </div>
                            <div class="legend-val">8 rooms</div>
                        </div>
                        <div class="legend-bar-wrap">
                            <div class="legend-bar" style="width:16%;background:var(--sky);opacity:0.6"></div>
                        </div>

                        <div class="legend-item">
                            <div class="legend-left">
                                <div class="legend-dot" style="background:var(--gold)"></div>
                                <div class="legend-label">Maintenance</div>
                            </div>
                            <div class="legend-val">4 rooms</div>
                        </div>
                        <div class="legend-bar-wrap">
                            <div class="legend-bar" style="width:8%;background:var(--gold);opacity:0.6"></div>
                        </div>

                        <div class="legend-item">
                            <div class="legend-left">
                                <div class="legend-dot" style="background:var(--coral)"></div>
                                <div class="legend-label">Checkout Due</div>
                            </div>
                            <div class="legend-val">2 rooms</div>
                        </div>
                        <div class="legend-bar-wrap">
                            <div class="legend-bar" style="width:4%;background:var(--coral);opacity:0.6"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Bottom Row -->
        <div class="bottom-grid">
            <!-- Quick Actions -->
            <div class="panel">
                <div class="panel-header">
                    <div>
                        <div class="panel-title">Quick Actions</div>
                        <div class="panel-subtitle">Frequently used operations</div>
                    </div>
                </div>
                <div class="actions-grid">
                    <a href="addReservation.jsp" class="action-card">
                        <div class="action-icon">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="16"/><line x1="8" y1="12" x2="16" y2="12"/></svg>
                        </div>
                        <div class="action-name">New Reservation</div>
                        <div class="action-desc">Add a guest booking</div>
                    </a>
                    <a href="billing.jsp" class="action-card">
                        <div class="action-icon">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="5" width="20" height="14" rx="2"/><line x1="2" y1="10" x2="22" y2="10"/></svg>
                        </div>
                        <div class="action-name">Generate Bill</div>
                        <div class="action-desc">Calculate stay cost</div>
                    </a>
                    <a href="guests.jsp" class="action-card">
                        <div class="action-icon">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                        </div>
                        <div class="action-name">Guest Records</div>
                        <div class="action-desc">View all guests</div>
                    </a>
                    <a href="reports.jsp" class="action-card">
                        <div class="action-icon">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg>
                        </div>
                        <div class="action-name">Reports</div>
                        <div class="action-desc">View analytics</div>
                    </a>
                    <a href="rooms.jsp" class="action-card">
                        <div class="action-icon">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M3 9l9-7 9 7v11a2 2 0 01-2 2H5a2 2 0 01-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
                        </div>
                        <div class="action-name">Room Status</div>
                        <div class="action-desc">Check availability</div>
                    </a>
                    <a href="help.jsp" class="action-card">
                        <div class="action-icon">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
                        </div>
                        <div class="action-name">Help & Guide</div>
                        <div class="action-desc">Staff manual</div>
                    </a>
                </div>
            </div>

            <!-- Activity Feed -->
            <div class="panel">
                <div class="panel-header">
                    <div>
                        <div class="panel-title">Recent Activity</div>
                        <div class="panel-subtitle">Live system events</div>
                    </div>
                    <a class="panel-action" href="#">Clear</a>
                </div>
                <div class="activity-list">
                    <div class="activity-item">
                        <div class="activity-dot" style="background:var(--teal)"></div>
                        <div>
                            <div class="activity-text">New reservation by <span>Kavinda Perera</span> for Ocean Suite 201</div>
                            <div class="activity-time">2 minutes ago</div>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-dot" style="background:var(--coral)"></div>
                        <div>
                            <div class="activity-text"><span>Ravi Mendis</span> checked out from Garden View 312</div>
                            <div class="activity-time">41 minutes ago</div>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-dot" style="background:var(--gold)"></div>
                        <div>
                            <div class="activity-text">Bill generated for <span>Nilufar Silva</span> ? Rs. 24,500</div>
                            <div class="activity-time">1 hour ago</div>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-dot" style="background:var(--sky)"></div>
                        <div>
                            <div class="activity-text">Room 418 moved to <span>Available</span> after maintenance</div>
                            <div class="activity-time">3 hours ago</div>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-dot" style="background:var(--teal)"></div>
                        <div>
                            <div class="activity-text">Reservation <span>#RES-0039</span> confirmed for Amara Jayasinghe</div>
                            <div class="activity-time">5 hours ago</div>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-dot" style="background:var(--gold)"></div>
                        <div>
                            <div class="activity-text">Monthly report generated for <span>January 2026</span></div>
                            <div class="activity-time">Yesterday</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

</body>
</html>