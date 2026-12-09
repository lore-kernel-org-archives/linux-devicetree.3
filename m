Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803594;
	b=rW5fs+IMQYVC5DCWDD38Cc+RUR0EXUDqTTs9tbjOlJDwoe8RSn0ZTMHjNPAG1q/MMV/j
	 OCsGtjarFyFUhLsMFJ+7V0M0Bj7Buf1irctu3dA+mOL+p7LARkkoEMaE+ziogbjipPL19
	 goTnvBAPuWP/W5TPonnaodVnrs1lKIYYJMuXGBpCRVtv3iR2SG1zNWFdpcqEajZNsH0+O
	 plfoO0hcy3opx5+CtpINUdOa340+pEg5w43cpL7XQLH9UADsOKCUuzpd2On1G8KdVanYr
	 BmT+VEOYWKPJ75nUBZXmp7Frt4SsjnCcZLbg6+73yZTtzJPcZyRFPCnRv0QOq4HMrWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OGpOsgfn51gozYgcFTZhO+QGvT95YaVE9eC+jyDcdUM=;
	b=Oi8J0aGNalQXb93xoMvNRasqBZgGKCuEUnp7vwLxLiUev6ZN9d9J62bq7PGGzVg0Cz9S
	 soHwl/h/BddpAzCLkOlTNa3dd77VlwqQB4QAttuCTGcaRf5nimLP4ZkK6imKexrl9zdMk
	 J80q4amicqILRdmcj9OoH+M3T0zzSB9bOwRY/0GQsFrl9o2krmbM2+jvPeaBZF9I6VPjr
	 91xcXlS7RBaLXY/iPjzpI5HOjoqMMdox7QDAqRuwqxPFFspaQ6ZtQ8iw5pjosBiVj8+jG
	 tMVlJbgqqs0YW1sfY2Zmy/wETHUmxaxBgKFhAUmxSc8aTYGcaSWnLZrIwEjc0oi9KmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hnqbyFL/";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00635606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00635606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnqbyFL/
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5587af3de8so98960966b.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:06:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803592; x=1797408392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OGpOsgfn51gozYgcFTZhO+QGvT95YaVE9eC+jyDcdUM=;
        b=hnqbyFL/k1lNUJDIpxJMNfscf2THChyfjm5Oaqr9Q33Oi0eacYZ9vKz6Y+HWT+NEdc
         xbY7KQ01I2Qo++IKchOhy+92S0QLc9I0j4hhAIfh0BfWrtpWnhTTWjy8iwhwut5Fn4TO
         JFk0JQ04+DqotsILHwy0DkAFBiDhpnUDLN3dCOUdSuGTpnVuT0ikPxgZSBNa1MGG1gwq
         RX9XAV/KuEdJeL3Exe8o5s8mpkN4ctSq+ToE5sjG7AS35gonX+Se8JFyQGqP5aaSsXJA
         E51UJMhh2KmrpETao6CmTx1jRPmv6wHA7JwJiIY0xbUZeqIjNcACZ7YEEwX6qA1pL4KJ
         LXuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803592; x=1797408392;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OGpOsgfn51gozYgcFTZhO+QGvT95YaVE9eC+jyDcdUM=;
        b=ZsN+Kiq970U4wHGnat5cZYR+P1sgH7ylS9OWBVv07xP17wAosUiwJmrU+ZVUr+NgmP
         Uh7C3FRHccaTR3x58W6uZN4lIk8asn/Kx7dae1APFT10Q1p4r3MufTP3LBstjgfbB2ZB
         LPR8BXirsPE/vI77Da02Lo2V1a/Fn94IuQCCN+gz5euResyGsZ1brQdMnbS76KIYnMo9
         EcMMtJ+qNKoJ/bzh4FzMeiDqCLzQT+v4nBgNLjcBIDWdm2RQK9g4hgE3Ne3I2EEEEoS7
         koMGVj2Q1NUc3F7nfaRsutQbsGKkIIWBFS5Y6m8RYO95TsvTPQPYJ3En9rl/B+GFOB7d
         U/yw==
X-Forwarded-Encrypted: i=1; AL+hErHecWuzM8vjSk4EJVaUS/spNJKaqYCmZtrykypn6Z6RfZzr5w9H5+3bR6PJOR1LWnW2zAVP+7kyZtHR@vger.kernel.org
X-Gm-Message-State: AB4q+uH4LS/UiYYFOEzpYg6KpV07EMGTWUXwbqYm3pRusU3pkpH46oQR
	PZ5jqh92Ts/wS9l6uv1S4PMeAd+BzzvNS1nJym5vORozw7lTK+fN3UgU
X-Gm-Gg: AZFdTZeUaNtf8Ynp2bkpxiD9z8WIMAJjR/yrhTf1PWYzCJfIpEk7s3Hubt9kUbAJiAh
	hGQ6CrAxBy3st9hGV6skQhFFXcgCpW2aCuoOJUw7JVG45OGAAWahvviiDuZKZOxLFyyS1mjzf/g
	i/B9iz3z4VElCuqBxSQ9aMxXoKUYapZGr6XvVImHqCs/BU6UPSeSbGUQsXNMoI5SAHA5yG7JKOn
	SvnmctxbdsSOf1O2zdHKsm/7nyHaKcufrXG//FzUe1CuLP66kI3kTdMoIJ+ia9O8dBZBVcYRmfZ
	KTgX/K4LEwrxdojDedGyCl9kaKxHH/1jrmnqvdkdOMOsmvUVKH1BCQqRzCRjkj36koE48fbwiy+
	3H7+HbE7tZUG4qTZlJY1hNk2acT2kCdPVoQ8uoCoLQC2z/wLtPsSvJqN7vTEKNaOxrwp7JE4Y/1
	ybdydCl0RVAOgQB7dthZJtINXfs8mJsnoBdXTGC+KTkyhMcXDpqnREKIlQ/3Y9asp5ldr+VG9zf
	zK9UtzBDGopz6bDcjnk/1QvJF/HLld4D4sFlUWcLi6xTS7AgdM2zlfyksLF5QwpzEWV5XVDa8bH
	J7V5rS1Xebuq4Mo0kXevfXwI+5Oac3dEecGKjwoxfTzuPrHglQ==
X-Received: by 2002:a17:906:1982:b0:c55:8df1:402d with SMTP id a640c23a62f3a-c55965eb806mr101579866b.35.1796803592046;
        Wed, 09 Dec 2026 00:06:32 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7d484sm57291866b.68.2026.12.09.00.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:31 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v3 0/4] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Date: Wed,  9 Dec 2026 09:06:25 +0100
Message-ID: <20261209080629.24676-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This adds support for the ASUS RT-AX56U router (BCM6755, BCM47622
family). The SMP patches from Linus and Jie are in soc/next now, so
this is based on soc/next.

Working: serial, 4 CPUs, watchdog, NAND (read-only). Reboot needs
Linus' watchdog restart patch [1], I tested with it. The WAN port works
with my netdev series, its node comes later.

Changes since v2:
- drop the reboot node, use the watchdog restart instead (Linus)
- rebase on soc/next, the SMP patches are merged

[1] https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/
v2: https://lore.kernel.org/all/20261206193528.136838-1-wafgo01@gmail.com/

Wadim Mueller (4):
  dt-bindings: mfd: brcm,twd: Add BCM47622
  ARM: dts: broadcom: bcm47622: Add TWD and MDIO
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   8 +
 .../devicetree/bindings/mfd/brcm,twd.yaml     |   1 +
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  21 +++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 143 ++++++++++++++++++
 5 files changed, 174 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts


base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
-- 
2.56.1

