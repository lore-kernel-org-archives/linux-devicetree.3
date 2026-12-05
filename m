Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462380;
	b=Ml45KKbRunNb8Zg/up7V4AVCY1JxNQVHOkOYLqnEq3rsqMLPlsGLeIImoM/D+KASiRLd
	 UIgIBMuHEYUgMjOgqKS+hxg5dwLoV//BygCpW8CqKRCSRQmcrnUvPAbbcAzQ9olVh60Qc
	 6VzeH14pmeUPOog9g0ABU7MJ72Z/w7j2InL9Uk3pRL1gNPMVitX6x7DlY70Va6dLkzgU+
	 eqyDO+3SacJJgM520bt4XIA7VOc30ThJM6QSr7KgK7wKiq+1jUfvzvWwVFa4zBsI6bJ+T
	 MmcKSsl0yxkcbMNMJExELU5QNCXhvYKpR0nBQljYfvvAq9kFRYST63ZXI+ydPmykiHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
	b=VYQShddXxriu1dnu/gSceQmi9mxH4mazLJIhBF9aLFMRsykP02GlqEaLIGM3c+9aF0CR
	 i1Ned6wIQIBFDRTUBI5/LYlLKft8tKAtBHF/awAkkXycZBTSwi6DxYbj9c4O6ALRd5yEb
	 LjSEA8VrBu9UwczShB1o2aKDSnFPpI1LpJBJFSdodQ2W5xhwyZCeM36R/RjVtZoy1VxG6
	 i6tLAAz1jrYZRmz/Pgw9THBT4V4dScoEgGBAZHJg1Z/Fa39X1pHTbbf9GPVIJ55+THzd1
	 b0U3VvbVURHkQzYCMG/ZTUUh6MFBRMk37RCmU91wjm1byblRT1ph7Mzb/kwB22nRWQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQ+lQ04x;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9389606A685
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 09:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9389606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQ+lQ04x
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso11845781fa.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 01:19:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462378; x=1797067178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=zQ+lQ04xJJft0UvE843cKsvCYfMHXGTL5lHjH5m+Hva1cQwi57LeFDWhNvUQkHJPi5
         3Yiy9iTcGI68ezhI6ktqRXu4/gB+KShjAoco4wYZElQ5P4hvPEukIG+hBbPlc69dWMwg
         rsvsjOrQmVvubKxJiSTUWYfnLtt2K0G+EG7UjRSzTGogh/EvaTHr0jmZ3hcguZF0jQjN
         gmLU9+vmqYGBWHmbTtbKctv+f5h/+zEAwg7Hla6g0jDySfL5Wfza0lNp+Isu+wgYj+E0
         AcXBh8MO/3PuqzCO6J8ZbfsXtVzkTQqJKuZpWnXIhwn3aT2bYMGqE6Wtgl1EtqCn5cHL
         /mlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462378; x=1797067178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=mDy7aMMpOg4qy5OknJiJCqVV+a5qH6RQvctk54I9KRvGJx5oSLesm2/eyPnuYaPPeH
         hL2nel6CDB6g/ZNXcswwKRJmrQOYk5gVtcnxGmWwPWMYGsuplffmxHrh1Q7u/XZtYulr
         eJJ9q6IGsKOPxcKCARlAW+lGEJprCeEHHaWaW1Ye7Q8twIcTclsA36Qh5+xlMbmzq8f5
         Q11NBjZM/LGz3jEG0aEcv4rAqukl93KwuD3/dGhzEvOn1ajnnWt4Ti0FWMPCU7+GMLIn
         mpkegBM418nUvdv8WN59jHEWb2CuyrZcWnhHGbGGEVdcZH4oTkXS1eK3OCKmb30k64Y+
         OlqQ==
X-Forwarded-Encrypted: i=1; AL+hErE5bQ+swEaPG79v4cxRnRsT3hr5po51qVFkR++jK56EQEdyRGM69fdORQT1811hIkKR7H8cpP1REeqh@vger.kernel.org
X-Gm-Message-State: AB4q+uFo80Qie4caYqyf0nubRhECDbq+gUHWK6rkJVR5zG8DiXQQtOqL
	NSxwbJev5CIAUj0UM5pPK6cEzURRRhmFB4ruw8+A+C/JrGhHV/riJNfB
X-Gm-Gg: AZFdTZdPlqdBRAzdrAiyUwgqLjLv00kcvUrGB/QPiK/MlMFP52/bIof0NFCCRtpWlUL
	nLTrEj9MjHBP/KKz+n4M+Oyf9n3/fRS8joHipoMFgt3tEhY5bLUmWknaFsETJOcWuzCpzl3Tarj
	X3UoAx6i0kP2/IHLORoATUNFqf7sk2dTb1/6mibfjtPZqmrWRoaXXokalKD4neebN0nKdhtnRRN
	4IzQDFT9eP3zAyOI2AdGZ/lQ9FG8iYAZzcMLQe80riS9KW4Pys9qLh/nPMCC9mdocaZXOuJ/EjH
	WeqH+V2vOSdbB36ZNr4o6kjcTkSjVxhCJ1tzbfhZ+x3KnLs7KkMS0qzktuu0jt1saxLCAVN8D06
	tYZ6l+QVx3IT3jhf/W7+nl+zYSopsfG4xDmQC2Z94sU1swktj3wJk+azva+FhYfVJr02EcUNtHI
	XTYm63JK5i5sripFpnnVs6VNOQX/Kfc0XqvC7trxSeyA8FlR3E4A9HyTYqzVev01GYFtD+Un09A
	L1C0zJ5EiDlXobU8QuR3NBDwcKzp3PrGGbZlo/2ATgNeNWPH1SDs08j7ubJBuMcAPgxzZ8H1RO3
	Sm1a+qoaRaqIc9GmiEizeAJBtBaQQ/AMUOm0WosZNWNYREA=
X-Received: by 2002:a05:6512:a4c8:20b0:5c3:36ac:e0c6 with SMTP id 2adb3069b0e04-5c3861c9e33mr695032e87.54.1796462378041;
        Sat, 05 Dec 2026 01:19:38 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa29c8sm1290667e87.63.2026.12.05.01.19.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:19:37 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v10 1/2] net: phy: dap8211r: fix kernel-doc comments for extended register helpers
Date: Sat,  5 Dec 2026 12:19:30 +0300
Message-ID: <20261205091933.3244976-2-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205091933.3244976-1-a.shimko.dev@gmail.com>
References: <20261205091933.3244976-1-a.shimko.dev@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The kernel-doc comments for dap8211r_read_ext() and dap8211r_modify_ext()
incorrectly state that the caller must hold the MDIO bus lock.

Remove the misleading sentence from both comments since the functions
lock MDIO internally by themselves.

Fixes: d90265e75584d ("net: phy: add DAPU Telecom DAP8211R(I) Gigabit Ethernet PHY driver")
Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/dap8211r.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
index 0bf770f8ebbb..1fe20efd394d 100644
--- a/drivers/net/phy/dap8211r.c
+++ b/drivers/net/phy/dap8211r.c
@@ -69,7 +69,6 @@ static const int dap8211r_internal_delay[] = {0, 150, 300, 450, 600, 750, 900,
  * @reg: Extended register address
  *
  * Reads a PHY extended register using the indirect access method.
- * The caller must hold the MDIO bus lock.
  *
  * Return: Register value on success, or negative error code
  */
@@ -97,7 +96,6 @@ static int dap8211r_read_ext(struct phy_device *phydev, u16 reg)
  *
  * Modifies a PHY extended register using the indirect access method.
  * New value = (old value & ~mask) | set.
- * The caller must hold the MDIO bus lock.
  *
  * Return: 0 on success, or negative error code
  */
-- 
2.43.0

