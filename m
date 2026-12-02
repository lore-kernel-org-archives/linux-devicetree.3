Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222616;
	b=WwVFbQpRm3kXmGl2aW8IafpRYrdUumRMl4x7+hmKzesuZZVj8Tkheg3xMMIyL16bQEim
	 OfUHf91U+QaVPu7SH4hSDpsXuwRSxUrY+Ib/BswFJ77khUvePydVpbBw0QICE54nNlgs9
	 lYhxGwq8UOr1gTzc/LhkELxwt5WUZxmkbxxwOXNVcv5oK9elrICNrlaj9BAVsAV20RjUr
	 AqIF13uoS4jepZ9Ww2APdXuFRfgz4qGN1Zrh0v6q1aQXp98/NEMFV1abqRqBWaLXHXg5Q
	 cFrbDAEHnB9OxoATupP0OuUg1lEdQNVcUgpS2/4RvP9WCSfxoBYhcqYfTUSeZPm3ADA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
	b=Qqc8pa/s/BHT2ycm6I6A6KrqqJEb+gYgFKEGvNMDx0A3TqoBMFYlVAbuBYIsbfecrjh/
	 4gS3JAWTLquKLr/7F6Q20D9Vm+aCOMug6gqBCav5IkIWJTDg7xlNjnR6z4KfkI+Msaub5
	 uzdlLHqH9FO7vyY5iiPcTe9ja9sjmxQFfG/XzifLY2ykwlAH24HTMkH3I/NyaOA+49bqT
	 HL0Walo41ZziZhMYdqt/B5xfo1jI3javcZPByJ600lJCNA6AzJLGpH8vW8usNqIPY2/tE
	 op3U/EHgGBssPlLVdx2CnuK6CCaGSm2T8Fcr2vgGVoWYSoaXi/8tNnXTMRtuE1c0hXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tcib6lBa;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E971F606A336
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E971F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tcib6lBa
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c07c7306e1so10770753e87.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 06:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222614; x=1796827414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=Tcib6lBaKyNO55W3x2hRiYk44LJz63wBtfKfrzFkZ6BkaoGJLRKRli32oIXNyHvmR3
         duVFYNxJqesRR7dDTfK3g2SK1dq7NHrvC+os7fzKaWK+ciXBVALOeYPC+ZxD/KLoZYpZ
         YNqGl9uffZgNqJD7r02D3Oh0q2/dO8Ak1tM/k5LWHczsfDe+h7OTCV44NWa8fzEMYKfi
         oXoRDsE3oB6BqRFPiDOziyiFy8hTZ0gPVBhMMWdGqjRne2Z7zQD1qPMt5U45CFUII7N8
         fTAkUVeAO5FkESRvTrGYR8pXVLMpr99n5JjDzgq2Ugi4YDNL+//DvR6STFxoAI8jQGor
         cnZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222614; x=1796827414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=bIR4KitaxaOtxdBzlYJAegvKnY+A1WZGCFjW3LkVBUeMxGUFBFavSkMoebPfYssFb0
         TqSFu9HzFnAeFNGyDG+QavInFo3lXZZE2ZQDFharUojXmVpzmCf50E535fkV0nYLtFky
         A1liD06e4kDSi+CLD0iIC0UiQKeanweuLvRPY4aU/4f3avgSiu2e+fVupBbE+qXrc/rc
         teBgGhYa3iMbE7Im0p4jk+U5Ypp1RifWVouk2U79Ti4sab7uXtfLkmRGDB5tERXP0W+O
         zoYVgpriOJt30G2C+wrw9xn47n9CpYGFSubcMn//uzRZSxnv/JCuvGBhTuv+dnjoj/yU
         bQHQ==
X-Forwarded-Encrypted: i=1; AL+hErEJ4QKu94a/YFZc6BCOZEzKhIZrqq+i3QU+Id5ubHuQIA8HjsRJI0ArQufbfuQmtRsEFS4WfufHiZJM@vger.kernel.org
X-Gm-Message-State: APuU4Z/bcCO3W1GlPPDs3HZNbUAZuFfSVIzs/gppIL87fIwm5kP+ac1t
	d1CnnNfQajjw5HbV9V71hLnEiMXC42DhDHDTAppjRDIfsUWT6yFrJGAu
X-Gm-Gg: AZFdTZcOIfE1Th7YBdFHsc3m61qn0s2/zpIPyVb7Xdn3dARNKrXGII21JdfFtxCJKXp
	ragCynaupAbKjsq3GimzF3Ny2vnkYHc68O6AHEsKIOjy8NeKwQ/YBflM8yam5PuH5x5VA1cNIk0
	brj1w9R6lIuIraP/P0prxCWBJDU5vs0IP20ENCploinLZDHQPIewlnr9wYPGOBQC4/s0GF14YYX
	Yau3/abi7HUGT51TwwJlgiBH+u1y8Tp/Nwl3LGwFK/LsW0RcHsnW42b7Z/wg2DdcxD3Vx+guxIP
	rLzpvSUYJG5+VmTqg+5yATsdDlqUop5htMcLohemdt/rFShntS7Bk5BuUOhClT4qk2nkZZxAqCv
	aAuhX1ErquwGsRSWZkWahh/uM3JD3J2ykbQRtXiF/B6/pEg5t6/AwPUE8HI8Y3yQ2YEN+i4mWzv
	01TcxO/CVYCyA/MFDVc4rO54Z9m/pFghZluv8ytqy4L9HEm6qL1FlJWpY1OL7jzmR6sPTEuZAYA
	HU+iuKgRzQFSq5BRDEKta1VSUmPW1iIZFyLK1mBJTuGuL1e+56OVs/frQaQ7Y6OOElt0QHQt7eO
	uNyTqzcsgkTBSmvzwbFPZAbX9LrHKrAjBYFxZhnvu9smRdE=
X-Received: by 2002:a05:6512:3d10:b0:5bf:aa60:26ac with SMTP id 2adb3069b0e04-5c1bc86137amr11829662e87.67.1796222613972;
        Wed, 02 Dec 2026 06:43:33 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd017708sm9585066e87.35.2026.12.02.06.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:43:33 -0800 (PST)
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
Subject: [PATCH net-next v8 1/3] net: phy: dap8211r: fix kernel-doc comments for extended register helpers
Date: Wed,  2 Dec 2026 17:43:24 +0300
Message-ID: <20261202144329.3167956-2-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
References: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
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

