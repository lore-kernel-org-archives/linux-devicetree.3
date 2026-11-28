Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=149.28.215.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795904255;
	b=lTFQ92cnLdjE7HyPX+qwgF1nIZcV2939DmMC3po+AH0Z90GVmWCYwDU9Cz4YPfflQmzF
	 vwnBoZ8TrAXB8ERRePxTa1CWPvihE0+za7t9scIWTTeXY3PNaNxm0/w09DBp2LVRutDh7
	 muJrR9b/ztRb8SwIi38dS50otv6EUJPGyg9DZ4e3VmZWJEGAHt930ZJeq/c9qOey8sKSr
	 2LaC0DQ6pPsmguYLwjckx7W3wj9j59QstOMdu4rCw0m/EaQdaWMQgNbtvcst3l82YOVDC
	 Ux1344EGrDKVqWn7cP2NcaRwi6MREsktn5DU197NtVybm0g67UB+YFsV5LMsGlF2mSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904255;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YB/NLva+kB2XP7F032KjraHivyxdhB6Ukp2VlIAnmAQ=;
	b=rtB6zd3zS3WD2TzHgcN5nofdA24pzD/DteRoMfpKwIJL8SwQVqErkIKSz4r/ufvosOIr
	 hC8FzZqeF5jZQBriAmhH2R/2kk0IQios7fSRsR8PFrMpeh+bYR3CCZoTEY6o3OCcU8hH1
	 l/yB2iIgDuLfk2cMRXpzvuiJzsn4HiyTTHHWOlkeBCPi+IlGuPF5cqWfgeb0rjWqA90eg
	 GilY6VrV4/AHmomXJndS6lKyrz796wMWDTmpQwb6sPYxMv/32c2z7zVrisuA/m5ZQabL9
	 WxegBKE3LfOLgzN8j2OapkEL8V5bXH8PRiXgUp/Q9+6/OtvbbsjP67AYILpLo6H3Tkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kwiboo.se;
	spf=pass smtp.mailfrom=fe-bounces.kwiboo.se;
	dkim=pass header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=gYcdpG6r;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=mhArKHz4;
	arc=none smtp.remote-ip=149.28.215.223
Received: from smtp.forwardemail.net (smtp.forwardemail.net [149.28.215.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E1AA606A31C
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 22:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E1AA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kwiboo.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.kwiboo.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=gYcdpG6r;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=mhArKHz4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-e1b5cab7be;
 t=1795904247; bh=YB/NLva+kB2XP7F032KjraHivyxdhB6Ukp2VlIAnmAQ=;
 b=gYcdpG6rNZeOCHbp5DdDPzdRZ74GglZg9gdEmnyC8tNkJMy4CTzK7bmMFhP7PID+xza+Fv9jp
 rxnoH0pbbviMv/pF9WD0lp3q1pnjo8mRZ4I9ydLYMHIlrJpC7x4wvbAMLgv8gwdJP4+vrCdj1Jm
 tvpuT85Mwh0tOgbpBi0irzeEtnbjTap27r9Gvt5hxBEnyujtFgyYezgURxnGK1e9c9NANwShTAE
 kh6uB135N6DFXR/1M44m5eKa9ezkKtiMirRR9LWCYj8fZ5MRVmkieBT0zolgOG8HGUeANPwJuns
 GX6Fx/tCKpaWUP0HRCwIUF8GXplUbptFluj5pyoXr7KQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1795904247; bh=YB/NLva+kB2XP7F032KjraHivyxdhB6Ukp2VlIAnmAQ=;
 b=mhArKHz43cT0oiotLoubEZ1l/2YmlBQInKf5ekKzEttJziMrSIZOAEry2XJD2JKfVluLBrC21
 Je0FJKw2QoVW9i9Jg9N8JjdSlGoDtsfTIdIPqkNDxV1Ln+FYqx+bhrYUv9Uf5ysNgGOp/9RbZnG
 qmKr65YJrnlKTZM2zMbX3uc=
CFBL-Feedback-ID: 6b0b52ed265b4cf8ece3f803:82b3d5948aac79d86fd3ad344785d81c
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b0b52ed265b4cf8ece3f803
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 149.28.215.223
X-Forward-Email-Version: 2.19.39
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Jonas Karlman <jonas@kwiboo.se>
To: Srinivas Kandagatla <srini@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jonas Karlman <jonas@kwiboo.se>
Subject: [PATCH 0/3] nvmem: rockchip-otp: Add support for RK3506
Date: Sat, 28 Nov 2026 22:17:09 +0000
Message-ID: <20261128221713.47445-1-jonas@kwiboo.se>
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

This series adds support for the OTP controller in Rockchip RK3506 SoC.

The OTP controller is very similar to the one in RK3528, except that
trying to read data from byte offset 120-127 result in an ECC error:

  rockchip-otp ff4f0000.efuse: ecc check error during read setup

So, size have been limited to 120 bytes instead of RK3528's 128 bytes.

The final devicetree patch depends on the series "ARM: dts: rockchip:
Add Luckfox Lyra boards" [1] for a clean apply.

hexdump from an ArmSoM Forge1 RK3506J board:

  > hexdump -C /sys/devices/platform/soc/ff4f0000.efuse/rockchip-otp0/nvmem
  00000000  52 4b 35 06 32 00 ff 00  0a 01 4d 34 53 33 37 34  |RK5.2.....M4S374|
  00000010  00 00 00 00 00 00 00 04  0f 3a 00 00 00 00 03 04  |.........:......|
  00000020  00 02 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
  00000030  00 00 00 00 3d 00 00 00  00 00 00 00 00 00 00 00  |....=...........|
  00000040  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
  *
  00000070  00 00 00 00 00 00 00 00                           |........|
  00000078

[1] https://patch.msgid.link/20261125214421.1580359-1-jonas@kwiboo.se/

Jonas Karlman (3):
  dt-bindings: nvmem: rockchip,otp: Add compatible for RK3506
  nvmem: rockchip-otp: Add support for RK3506
  ARM: dts: rockchip: Enable OTP controller for RK3506

 .../bindings/nvmem/rockchip,otp.yaml          |  2 +
 arch/arm/boot/dts/rockchip/rk3506.dtsi        | 43 +++++++++++++++++++
 drivers/nvmem/rockchip-otp.c                  | 12 ++++++
 3 files changed, 57 insertions(+)
---
Based-on: <20261125214421.1580359-1-jonas@kwiboo.se>

-- 
2.56.1

