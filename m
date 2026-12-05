Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489793;
	b=Wg6Gt23NjQ52fhG7LdqIOVWEQM1DX1bea64AWjGW/Em9d1i0qUxdtl81OhWEhMHuIjP2
	 pM263aPAQLxtEdlY5mt2s5VnTnLE83XaCjvlFaxhbli0PO3ySughwQUZJuD86vWOKurcp
	 mP/JJeTkayDWJvPmKyITveYKgf7MG90WpIV7/MHaw88UPTN9Es4w4b+5LpCgbf23O3HRb
	 qFBjcPDmVmd0TYqVdhiUjC7KRR/K02fYqTev23KMSk/KHCMirAFvx4hbKClqUwJAFSIeS
	 eNSCMDYN5aOEtMQeYZNsplb91KQhWQSAzRx7j3n7/cPecvStQIVsE2QMo6weX5PBcnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uZtZOvxQMA8AMgkRg0SWlRi0izZxAL/fFPbCcuvrkUA=;
	b=CRr/qIzymqCo6YacMchPLM2c/liqcp77+OtIsLeWoINS1XxZLBnj3yN/RAMq9ia9KaRw
	 ePx0FmqIHbfvOs9oD6RsWD8tAw5Tgen2GoU8TppHKjRr2eEVglniehxXyy4lU5+Jv5rEv
	 Q4cja1QMsaeXQLaSyDuDi5IOQzgrjpsLeRLsJMnOnx0IwEEZYl8BT76+qc9Oz2MyjsHBB
	 fQzkd/kYbO+4g91+NTa3hMK4kKOk+LYal53X5lKsVX4G8d1SsgObqRRlTK+niCDNYEfpY
	 cujnhjL3Qd/xk00WCPfncP/bb2Yr8J/CzlGaJF1oUx7l9G3o37ljlDSX9AB6yRBjjJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huhXqr+I;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E36A606A33B
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 16:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E36A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huhXqr+I
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so21653365e9.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 08:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489791; x=1797094591; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZtZOvxQMA8AMgkRg0SWlRi0izZxAL/fFPbCcuvrkUA=;
        b=huhXqr+IT16ZN8Kh5TkAf8iqKQRyiHTky3Y1UhvC4ZMlyLbkD5QIWKEGhhFYiDKrOx
         Xck4xTBsS8A0ZctX9dXVeh0Bw5TrEEugvQWwAPRegyqlRu4VPCra/JRi4QU3qm6uSygW
         WKtPady19bDtguhAB2oFY6UaoGsJg73jonQ5I0wyGdW+aWZxrp5iips6q3OtM5qjUq55
         jxwcYs0JjiDRgDAv8veVDONImzJSamfG5BDYtqs+hGrblMfrr9aE6hs2KDxhJF55bJMD
         FhUX6iN6QYRMHcIGgkY8rYuUEiyiEvCpOLWY4ylStVtenhvrUbAvfmrY8nEVFbddgqC+
         GB2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489792; x=1797094592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZtZOvxQMA8AMgkRg0SWlRi0izZxAL/fFPbCcuvrkUA=;
        b=wqENzlZyoRjNZtZE7bS2QKksmG4lBu3EjKK9QOoCaiMt71knyEA8mo62g6GZx7xzIg
         72FQF5YIb8ZQRWS10pFc+3FjifEJPEipG3ip8UleUF1/lrYC/33H+fTMedeX4mTa+ev9
         rsvj2wiVRpcdB8lwhRXTHC9pv43PZmHX2jNY5emrQv0prXXopK0thvck64fS/G5XZ0lC
         /neKobZA+UhiZpP2PHxkwhOfRj8O+LGioDc5+Ul1o1/d99PkpKHMJm4tj6Ia7/kMdzRw
         JFhlg91J/+m7uQw9plDjVCFvSwqRD1qB0OMylZC8ugrGVl3eWOA9liyt8ty+of83bl5R
         tjgg==
X-Forwarded-Encrypted: i=1; AL+hErGWw5aR9DmKGeJ7ughsi3u9R7Fl065fGWP+ZWhREJcNGeLLjMZATkROH/MDgQd/JrecxTaTip342G4u@vger.kernel.org
X-Gm-Message-State: APuU4Z+EjfiRivQtmJpfVX1kHkM6MA9+niS5Q6pk27Gr1JCfC5Fr0NKt
	Z7NxkEXtRga1Lw2eEc7O9tO3SgcBiNYp3HPe4qewfMIAJR446H2q59tOlYy7iw==
X-Gm-Gg: AZFdTZfHx9sE1xM9UXxgINjbECemNYd6X5p0EmUulwkcjqVYAFMDUVgrN5MKNc58e8u
	fxrnce9g0qjxBb0qF4al8ys3eo3hEmQ4LQd/z+U7jodLgDt/6KyfPJRpaOKUEW3aKiDzr+ud0Kv
	6wiXuRehMGm5rFK3T11xZTFAwRIN3CazYBN/1TAMZ2iLsmcRXkd9y6luu9E2eCWn8Et3Mn+2dgf
	bWPPj54BrPVTOcEQ3utpB8YD8FCGIvqMiX8kBhD1OEoW/9iaRH54WMhqNjdq6vN7oUe1SBGWQM/
	tiTk0C3ZYPgvDBiWwuCc/oPnGVxbjZGzhJoxcmZr6pWcMzs9PH6uawNS80tiSrUTihlAWIFKy55
	YbZCohil2udFn32U91qR5h6Bbot/Mb2vo2lqAi3gYVYVTsbqvtptFgvTJ1uJIGorjJK1DkxZYwA
	uPQ1mO3p3DIwGj4Zt6gJX4Dp8CWivdXdv6RhxYtPx2kNataABvEjmO0SlNXGvE0OVs3b26uYT29
	WdOHZCuG5YUZsH65F+At6v2nKcA9e7G+fceHLI7nXa7BykHX9Iac5YmbCWDlcbYFPpCdKTF6Pfv
	R2qRkNG/EROAdcGZth5q/AkSAxhmWwbYZHt/M3U42W8Cx0g3R/y1Z/AUfGb6PNOtOA==
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr107945325e9.4.1796489791546;
        Sat, 05 Dec 2026 08:56:31 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:dd5e:bea4:e35a:320f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17eefe6sm59769875e9.5.2026.12.05.08.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:56:31 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 05 Dec 2026 16:56:29 +0000
Subject: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
 support
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
In-Reply-To: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796489789; l=1514;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=8G1anHnFTPYyGk4HBRbS4bFP9NeT4Gt5PlaT1EK0K4o=;
 b=9ifsmVs4e4AB7ZPuqGlsOtPkfgHUUzFWZuHSwxoIXAzk/FE4YZiFl+4S6tH+NnLfDFMYLEJUT
 /ZJHbVNNB32BuE4vMlHsptlwU0GXmV+qV3nhH2x29zGvV8Pdge7ZVnD
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document the serial communication interface (RSCI) found on the Renesas
RZ/T2N (R9A07G076) SoC.

The RSCI IP on RZ/T2N is similar to that on RZ/T2H (R9A09G077), but its
serial clock (SCK) is not a fixed bus clock. It is fed by a CPG mux that
selects between the PLL1/PLL4 dividers and an external clock input. Since
the clock topology and the resulting clock handling differ from RZ/T2H,
add a separate compatible instead of reusing the RZ/T2H one.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
index 85ebb3056066..4fc9a7b0a9e8 100644
--- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
+++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
@@ -14,6 +14,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - renesas,r9a07g076-rsci # RZ/T2N
           - renesas,r9a08g046-rsci # RZ/G3L
           - renesas,r9a09g047-rsci # RZ/G3E
           - renesas,r9a09g077-rsci # RZ/T2H
@@ -102,7 +103,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: renesas,r9a09g077-rsci
+            enum:
+              - renesas,r9a07g076-rsci
+              - renesas,r9a09g077-rsci
     then:
       properties:
         interrupts:

-- 
2.43.0

