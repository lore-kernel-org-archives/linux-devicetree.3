Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796447071;
	b=11121F5Wl9jSJqtgz7C/u8SmJGX8l7uEsiexRRYeBY3o7v3dmhjdiqiS6QRXPgP5ifI5
	 OXrZITNPKR1opqjWxNfOFSc6s3EyKNw1XRuj5NA/4T65dW6Z/6B5+PGgTP7s8FSv1McXG
	 H0/MBGzaV107jTtsC6UFWAjYT8fRGUk4zyoAyC4Lco2g5HCutBx5S8Tpt/bPmQ36vMCW9
	 ZwRedO8kf503SEew+JvoTA6JR59VpiHSehjewjuPH5f95qRMAfflQeUQhOcQbGkAWUHf0
	 GEXhQ32KiMZQta8MByRGzSgp6nIrgfot1fxyF2lGYtJnrmC6pfZfhFinISKgI1L5k9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796447071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CrfWwb9grUh15TpGB15LXkBvozrETQA1WiDKFnVhizw=;
	b=ojFUIIgsG6T8wypl1cA2RDgzEp4hgc2+vMRt9Ib6x3YhtwHaoP8VAww62KCdMVWpKZry
	 E/uDbB5aYa//PVcSmRFAfmXKJ7smbcVT4FdChGcJTxjehBnQiX1nrjmi8wBgAotP9jtju
	 BSr486o/3MkWYh0pK+IyN+kELsZS9EUgXx1YEW12SNfV8C+sDH1ypCxwlXZwAWIROln+C
	 7HgXoQr+XViFzRTW8zTK2rIfus9zup7Tcq+feAbNa/iZwmseD+ISaLaJq33mqZkGfBxNU
	 BQI1GQhWjDGxEiiR//DNRd97y1a+UBN2nMhJs/LZlYQilVOnM2Z6GcfFb2z210DrkSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeivuHW7;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D8B606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 05:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7D8B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeivuHW7
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so982327b3a.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 21:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796447070; x=1797051870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CrfWwb9grUh15TpGB15LXkBvozrETQA1WiDKFnVhizw=;
        b=QeivuHW7fi2TkPtheiafjsj99ppKZ1DFpjbEB/XUns2QsksmFoJ8t9/w6Ewb7rMpFD
         n2SAwV7PZYYC7RHO1FXmtlqEfKAW3H78ndoHF/ZmyD2tObBPoFM9C50YqAlBz4g1MNgV
         W+/eq+MocOyoJpErZChftUkC9oVsTbV/te3G6SD8kUVlTiUTKUw2VFZxPw44dJcOjhSN
         XH1LTTeYkpoZLEQxVWhHeNTMaH3CGg1fBm2CYuVrgAHkH3zpJl6qzgqhiGvvfwYmcjX2
         Yfw1/Ik4fQsQqL6y/KA6d1JGU4lJNRB4MSPRMlDvwizzkA+sEuzgIrpZgCJv3rorCW5h
         PnVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796447070; x=1797051870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CrfWwb9grUh15TpGB15LXkBvozrETQA1WiDKFnVhizw=;
        b=UkxdFj6Y//Lew1R8fWC+uvhRmA9azuTwawSrzpPN1GWsiJeKBfn8kvBUURuDv6j8u4
         Wd3/TTktOQ3gEQC00Ttg1298xllaPnQ4v9SVpMoiKO/qbZJ0sKLvjn/HdzsTy3xU4dOz
         e2F9wTYdYkI0+UqLuczh3kR4FAq7aL59zsXdtYwtgFePtpauxXPlp4dA1W7z3/AufaFd
         icV+XfU8TCM1oeU1K+T88eThgPxnvWhs1C2E6GPgCDBiNhSpt/N+dSrI80dUeqYbhAde
         Cx3zF6hr4uhvdyYVXK9nKTOnZNLRvK+54BpmYV0P6+C2uGNdnu5ZWUAaw9jH17W1blS4
         YyWQ==
X-Forwarded-Encrypted: i=1; AL+hErFEAel/gqM8KPzwodSI+huVBON6h3H1PBbyk8WZKwxjyB4B06PiqhJOLcAVs+HbZopubYJ+CIDCL8l0@vger.kernel.org
X-Gm-Message-State: APuU4Z8JpK+CVcR0fOs/361ROAUQrYxLQlvxyEJZhL9jCSrGPL7PCIiX
	mBbMCYIFAgk1syf15fSQsrhLLiryrcdpnS616l4/yEW3VGS047DYenKJ
X-Gm-Gg: AZFdTZdXg6S8uksBLxSR8KVqjng62t0/zT2cdPqr0L4WLZpCEBM3HFIJSCJB1AHnBp3
	3sJVFc463uVYboU16oU+Y9/pnG3iTlbbdOZRMN5qTMym2wJdC3U1J2fg3R1ENQ/nuKTVpdh47gj
	eKixsLRFHjdpeAt9dtIflxD0vh+jYbFavW7x2ttegLF1PlkmMd5VKoLsNVMRVP49DxLMchuCP1Z
	w+gpzY08bfWbNJLz6kYiCHm87Mpi/c7O0sU3LbGGEIXg8/rXpSG67P5SUgwVn9t7lj/7q6lzGWP
	MYT16qnZc3tC83YvjZmiPTl+k0hr+cUbTOLrd5zpkfuO5ILI1QIkuiQBkJs39Lh+4ROoFEuzjoA
	xgeyzItDheox0hXrv7YJLGWDpfjtutZDjY03T6aafjcJplcI+bCqb6DGZmDoabyxVdg4ys/1Xtj
	stIhf6ufDi8ZXAFUoU8pqfqi5pEYf5zfTJYBXQKhK42yDISiRRSpPDbEpn1ppYxz9iRhKmj6NrS
	ZIyWKK+FQPT54uhCmilQUoeJpwuItxrALVEDyizLSDbLDP/Pe5uI8SprKrQDJYWjTQTM1v6loAa
	hfHszMBJnnQXrkH4Sle2CLKW1cuhkEXk/FZ2sz+xBaa78ULh/wHWZVpDZhZ9Xagm4efQOhLn+Z6
	ecup/lJi271xDjUqP/msmnUO4gDIikCtpDrD+HA7oIgUQ/EAmuMthhxQ4nu+ZcaBFUO4YAIZGva
	PfQA==
X-Received: by 2002:a05:6a00:909b:b0:876:194e:b8fe with SMTP id d2e1a72fcca58-8de2d32fdc0mr3866101b3a.26.1796447069590;
        Fri, 04 Dec 2026 21:04:29 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f00f0d3sm2829470b3a.4.2026.12.04.21.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:04:29 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] ARM: dts: marvell: armada-385-linksys: add switch port 6 node
Date: Fri,  4 Dec 2026 21:04:16 -0800
Message-ID: <20261205050417.61345-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205050417.61345-1-rosenp@gmail.com>
References: <20261205050417.61345-1-rosenp@gmail.com>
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

Switch port 6 is connected to eth0 over RGMII, but only port 5 (SGMII to
eth2) is described. Add port 6 as a second CPU port, as was done for the
Turris Omnia.

The port is strapped to RGMII with both RX and TX clock delays enabled
on the switch side (port status 0x0e07, physical control 0xc03e), so
describe it as rgmii-id.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 arch/arm/boot/dts/marvell/armada-385-linksys.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi b/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi
index 4116ed60f709..58ee283735e0 100644
--- a/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi
+++ b/arch/arm/boot/dts/marvell/armada-385-linksys.dtsi
@@ -201,6 +201,18 @@ fixed-link {
 					full-duplex;
 				};
 			};
+
+			/* RGMII, delays strapped on the switch */
+			ethernet-port@6 {
+				reg = <6>;
+				phy-mode = "rgmii-id";
+				ethernet = <&eth0>;
+
+				fixed-link {
+					speed = <1000>;
+					full-duplex;
+				};
+			};
 		};
 	};
 };
-- 
2.56.1

