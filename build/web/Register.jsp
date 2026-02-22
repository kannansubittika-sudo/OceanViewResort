<!DOCTYPE html>
<html>
<head>
    <title>Register - Ocean View Resort</title>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        :root {
            --ocean-deep: #0a1628;
            --ocean-mid: #0d2240;
            --teal: #00c5b3;
            --teal-glow: rgba(0, 197, 179, 0.15);
            --gold: #c9a84c;
            --white: #f0f4f8;
            --muted: rgba(240, 244, 248, 0.5);
        }

        body {
            font-family: 'Jost', sans-serif;
            background: var(--ocean-deep);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            position: relative;
        }

        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background:
                radial-gradient(ellipse 80% 60% at 20% 80%, rgba(0, 100, 160, 0.25) 0%, transparent 60%),
                radial-gradient(ellipse 60% 50% at 80% 20%, rgba(0, 197, 179, 0.1) 0%, transparent 55%),
                radial-gradient(ellipse 100% 80% at 50% 100%, rgba(10, 22, 40, 0.9) 0%, transparent 70%);
            pointer-events: none;
            z-index: 0;
        }

        .orb {
            position: fixed;
            border-radius: 50%;
            filter: blur(60px);
            pointer-events: none;
            z-index: 0;
            animation: drift 12s ease-in-out infinite;
        }
        .orb-1 { width: 400px; height: 400px; background: rgba(0, 90, 150, 0.18); top: -100px; left: -100px; animation-delay: 0s; }
        .orb-2 { width: 300px; height: 300px; background: rgba(0, 197, 179, 0.1); bottom: -80px; right: -80px; animation-delay: -6s; }
        .orb-3 { width: 250px; height: 250px; background: rgba(201, 168, 76, 0.06); top: 40%; left: 60%; animation-delay: -3s; }

        @keyframes drift {
            0%, 100% { transform: translate(0, 0) scale(1); }
            33% { transform: translate(30px, -20px) scale(1.05); }
            66% { transform: translate(-20px, 30px) scale(0.95); }
        }

        .grid {
            position: fixed;
            inset: 0;
            background-image:
                linear-gradient(rgba(0, 197, 179, 0.03) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0, 197, 179, 0.03) 1px, transparent 1px);
            background-size: 50px 50px;
            z-index: 0;
        }

        .wave-footer {
            position: fixed;
            bottom: 0; left: 0; right: 0;
            height: 120px;
            background: linear-gradient(to top, rgba(0, 80, 130, 0.15), transparent);
            z-index: 0;
            pointer-events: none;
        }

        /* Card */
        .card {
            position: relative;
            z-index: 10;
            width: 440px;
            padding: 48px 48px 44px;
            background: rgba(13, 34, 64, 0.7);
            backdrop-filter: blur(24px);
            -webkit-backdrop-filter: blur(24px);
            border: 1px solid rgba(0, 197, 179, 0.12);
            border-radius: 20px;
            box-shadow:
                0 40px 80px rgba(0, 0, 0, 0.5),
                0 0 0 1px rgba(255,255,255,0.04) inset,
                0 1px 0 rgba(255,255,255,0.08) inset;
            animation: fadeUp 0.8s cubic-bezier(0.16, 1, 0.3, 1) forwards;
            opacity: 0;
            transform: translateY(30px);
        }

        @keyframes fadeUp {
            to { opacity: 1; transform: translateY(0); }
        }

        /* Brand */
        .brand {
            text-align: center;
            margin-bottom: 36px;
        }

        .brand-icon {
            width: 56px; height: 56px;
            margin: 0 auto 16px;
            background: linear-gradient(135deg, var(--teal), #0099cc);
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 8px 24px rgba(0, 197, 179, 0.3);
            animation: iconPulse 3s ease-in-out infinite;
        }

        @keyframes iconPulse {
            0%, 100% { box-shadow: 0 8px 24px rgba(0, 197, 179, 0.3); }
            50% { box-shadow: 0 8px 36px rgba(0, 197, 179, 0.5); }
        }

        .brand-icon svg { width: 28px; height: 28px; fill: white; }

        .brand-name {
            font-family: 'Cormorant Garamond', serif;
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 0.3em;
            text-transform: uppercase;
            color: var(--teal);
            margin-bottom: 6px;
        }

        .brand-title {
            font-family: 'Cormorant Garamond', serif;
            font-size: 28px;
            font-weight: 300;
            color: var(--white);
            letter-spacing: 0.02em;
        }

        /* Two column layout for name fields */
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
        }

        .form-group {
            position: relative;
            margin-bottom: 18px;
        }

        .form-label {
            display: block;
            font-size: 11px;
            font-weight: 500;
            letter-spacing: 0.15em;
            text-transform: uppercase;
            color: var(--muted);
            margin-bottom: 8px;
        }

        .input-wrapper { position: relative; }

        .input-icon {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: rgba(0, 197, 179, 0.4);
            pointer-events: none;
            transition: color 0.3s;
        }

        .form-group:focus-within .input-icon { color: var(--teal); }

        input[type="text"],
        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 13px 16px 13px 46px;
            background: rgba(255, 255, 255, 0.04);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 10px;
            color: var(--white);
            font-family: 'Jost', sans-serif;
            font-size: 14px;
            font-weight: 300;
            letter-spacing: 0.02em;
            transition: all 0.3s ease;
            outline: none;
        }

        input::placeholder { color: rgba(240, 244, 248, 0.22); }

        input:focus {
            background: rgba(0, 197, 179, 0.06);
            border-color: rgba(0, 197, 179, 0.4);
            box-shadow: 0 0 0 3px rgba(0, 197, 179, 0.08), 0 4px 12px rgba(0,0,0,0.2);
        }

        /* Password strength bar */
        .strength-bar {
            display: flex;
            gap: 4px;
            margin-top: 8px;
        }
        .strength-segment {
            flex: 1;
            height: 3px;
            border-radius: 2px;
            background: rgba(255,255,255,0.08);
            transition: background 0.4s;
        }

        /* Submit */
        button[type="submit"] {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #28d49c 0%, #00c5b3 100%);
            border: none;
            border-radius: 10px;
            color: var(--ocean-deep);
            font-family: 'Jost', sans-serif;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 0.15em;
            text-transform: uppercase;
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            box-shadow: 0 8px 24px rgba(0, 197, 179, 0.25);
            margin-top: 8px;
        }

        button[type="submit"]::before {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, rgba(255,255,255,0.15) 0%, transparent 50%);
            opacity: 0;
            transition: opacity 0.3s;
        }

        button[type="submit"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 14px 32px rgba(0, 197, 179, 0.4);
        }

        button[type="submit"]:hover::before { opacity: 1; }
        button[type="submit"]:active { transform: translateY(0); }

        .divider {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 28px 0 24px;
        }
        .divider::before, .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: linear-gradient(90deg, transparent, rgba(0, 197, 179, 0.2), transparent);
        }
        .divider-dot { width: 4px; height: 4px; border-radius: 50%; background: var(--gold); opacity: 0.6; }

        .link {
            text-align: center;
            font-size: 13px;
            color: var(--muted);
            letter-spacing: 0.03em;
        }

        .link a {
            color: var(--teal);
            text-decoration: none;
            font-weight: 500;
            position: relative;
            transition: color 0.3s;
        }

        .link a::after {
            content: '';
            position: absolute;
            bottom: -1px; left: 0;
            width: 0; height: 1px;
            background: var(--teal);
            transition: width 0.3s;
        }
        .link a:hover::after { width: 100%; }

        /* Terms note */
        .terms {
            text-align: center;
            font-size: 11px;
            color: rgba(240,244,248,0.25);
            margin-top: 16px;
            letter-spacing: 0.03em;
            line-height: 1.6;
        }
        .terms a { color: rgba(0,197,179,0.5); text-decoration: none; }
        .terms a:hover { color: var(--teal); }
    </style>
</head>
<body>

<div class="orb orb-1"></div>
<div class="orb orb-2"></div>
<div class="orb orb-3"></div>
<div class="grid"></div>
<div class="wave-footer"></div>

<div class="card">
    <div class="brand">
        <div class="brand-icon">
            <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                <path d="M2 19c1.5 0 2.5-1 4-1s2.5 1 4 1 2.5-1 4-1 2.5 1 4 1v2c-1.5 0-2.5-1-4-1s-2.5 1-4 1-2.5-1-4-1-2.5 1-4 1v-2zm0-4c1.5 0 2.5-1 4-1s2.5 1 4 1 2.5-1 4-1 2.5 1 4 1v2c-1.5 0-2.5-1-4-1s-2.5 1-4 1-2.5-1-4-1-2.5 1-4 1v-2zm8-9l2-2 2 2 3-3 1.4 1.4L15 9.8l-3-3-3 3-1.4-1.4L10 6z"/>
            </svg>
        </div>
        <div class="brand-name">Ocean View Resort</div>
        <div class="brand-title">Create Account</div>
    </div>

    <form action="Register" method="post">

        <div class="form-group">
            <label class="form-label">Username</label>
            <div class="input-wrapper">
                <svg class="input-icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                    <circle cx="12" cy="7" r="4"/>
                </svg>
                <input type="text" name="username" placeholder="Choose a username" required>
            </div>
        </div>

        <div class="form-group">
            <label class="form-label">Email Address</label>
            <div class="input-wrapper">
                <svg class="input-icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/>
                    <polyline points="22,6 12,13 2,6"/>
                </svg>
                <input type="email" name="email" placeholder="your@email.com" required>
            </div>
        </div>

        <div class="form-group">
            <label class="form-label">Password</label>
            <div class="input-wrapper">
                <svg class="input-icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
                    <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                </svg>
                <input type="password" name="password" id="password" placeholder="Create a password" required oninput="checkStrength(this.value)">
            </div>
            <div class="strength-bar">
                <div class="strength-segment" id="s1"></div>
                <div class="strength-segment" id="s2"></div>
                <div class="strength-segment" id="s3"></div>
                <div class="strength-segment" id="s4"></div>
            </div>
        </div>

        <div class="form-group">
            <label class="form-label">Confirm Password</label>
            <div class="input-wrapper">
                <svg class="input-icon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
                </svg>
                <input type="password" name="confirm" placeholder="Repeat your password" required>
            </div>
        </div>

        <button type="submit">Create My Account</button>
    </form>

    <div class="terms">
        By registering, you agree to our <a href="#">Terms of Service</a> &amp; <a href="#">Privacy Policy</a>
    </div>

    <div class="divider"><div class="divider-dot"></div></div>

    <div class="link">
        Already have an account? <a href="login.jsp">Sign In</a>
    </div>
</div>

<script>
    function checkStrength(val) {
        const segments = [document.getElementById('s1'), document.getElementById('s2'), document.getElementById('s3'), document.getElementById('s4')];
        let score = 0;
        if (val.length >= 6) score++;
        if (val.length >= 10) score++;
        if (/[A-Z]/.test(val) && /[0-9]/.test(val)) score++;
        if (/[^A-Za-z0-9]/.test(val)) score++;

        const colors = ['#e74c3c', '#e67e22', '#f1c40f', '#00c5b3'];
        segments.forEach((seg, i) => {
            seg.style.background = i < score ? colors[score - 1] : 'rgba(255,255,255,0.08)';
        });
    }
</script>

</body>
</html>