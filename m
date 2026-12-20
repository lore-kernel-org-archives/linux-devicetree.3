Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761865;
	b=XUiJK4J8vOFVfFqgsA1zBmFHFum0u/ZHFGXpuy7RYxOi9WXIJjq3mtLzQ/+cy1E4G+0O
	 HHvGMyLF1m0USkgZY09WBsPAqdwyENb0qdv/mm6yWPTefuCC8EgSVRqeJXM9bHmwR+Sx6
	 FNTlOPSnK2ucMkJhGLhSYni1qAnVJOB5Y1AzTX6Zm/5IPBC4GFPxq+bGqPGLPQ0tCzBHD
	 zeGLLMxyW9eLpUjY/ZauS3EudtH01Z63Zu1Dgv08t9IJJxEmH63X8zmjB9Ou7+j+JJ+B2
	 qIu/b4UdX4pYYx4sViSkU+p3rc9peLfNJEuspCmqWTRokIf41oqz0bkfV0R5gdE3isw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761865;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=A2qDe/oST8Kw+ezmyb22g5nwEZu3245TdIK/gyA6jm8=;
	b=FgHXAttQpBSN1aiorf/ezkc5O1Mw/jb8gBGoDUN+ChPf1L3sPYisu9PArfOLZceYqTYl
	 5KkBD+FOstK2CQDtDsECaYm5wCE0n63hkf+CN657Pe1NwnTJ6kIcAuW/SXcxZLcZI36ft
	 oB7VM6oaQjwhkdYaQwdF05Ipr/ojfFdFv0/1KUceVtolx86AKc0zKi2ed+/+JIGjR5XBY
	 ORN+BFWJn1miY0RfCxGjoK/gSwhqHl/CRIkfnn7QcaF7ymkeXsMjtgGCCgZw824JNXR8b
	 rH4pLIV0bVkAuCLurBWJpJgp+eg9DkaUHpFvvkJpAMXrYjM1DD2+UvSq5JMr0KQc3Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=zOPhKbGo;
	arc=none smtp.remote-ip=43.163.128.44
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111E0606A337;
	Sun, 20 Dec 2026 10:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 111E0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=zOPhKbGo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797761853; bh=A2qDe/oST8Kw+ezmyb22g5nwEZu3245TdIK/gyA6jm8=;
	h=From:To:Cc:Subject:Date;
	b=zOPhKbGo+t9xQ03GBEes+HuNjddnI4xkfcrX02jdMruWvYCtYc6TftkZjydcnbjD1
	 hqLUZv14IZ/z59bOK91PZT6c16a2MAdCRvPnmjPqs8KP3k3thBjBYYieV2on7OEH8D
	 500KbxFPDSMqATTQZwpWI8hJAnHIUjxhe7XlXMD4=
Received: from MYJGMC.localdomain ([180.165.34.178])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 45EB940D; Sun, 20 Dec 2026 18:17:30 +0800
X-QQ-mid: xmsmtpt1797761850tfjx03467
Message-ID: <tencent_A65A405ED59C59E58BA9D4BAE98857D3B407@qq.com>
X-QQ-XMAILINFO: MZg/qcWmVFFrOANxLn0/5YiyPloc5b5GNFWmDzvNJl0VRjoz5jkOVYye/KMfIg
	 MnW3RBFacnXAe9A31kOkaM6q/NQosuSyLCZEvr3Xt4I/9rogwsG0E6jSWA/KJcAyzivB1QHy+FLl
	 XEpxM26lQp498yDxFcnzYiqsosDUX7oBWRU/aZdfG5sjZ68579Y0NYEkesgs8sdUhO0Fvl3Z4LNL
	 IAX7hI05nvoOMa+tYp83NeV2SvpRJ1Ub/O9wjayhwiLfyWF1jLrkHNLmazki7Jq2ppHYdljCbDvS
	 mpwzonDmr+VxZvN9ZF+3OjOZYnnbX42ZngTRV6H+ZNOfRPqbK1ftEUri+OHhLRYIdc852MJS851n
	 Uh+wMs+xyTzi63u3PZRo7735KbhOdDDlDoYZ++stOhLe6XyECo2d4gJG7yu+D6/SPdWgPtHtzxGI
	 XxvGhBAryL+l32nTjrUEMlnk811ciuSUWFLimXHYi1UrWFXC6HsWJldDRDhdFgy/d8FSCBBjkXRy
	 wblOe/GrCi7G7BNRRWwLzraSKJ3/Ay2L3zb3o3vNvsh7aTEjkV7vDIzHi1Gv9WgOb1LPHG8TH2EV
	 Pf5ALcdkFrUlSI8jCT6jDpwZgCBE3R63yRElPKDzpN1dCi3HQdfvO1soNw/kYNM1QTT133Ic7nbQ
	 mnlwmrRNfXSEU4WvR1l8QhAKAFemxU8KielRB49kOciyDVaDyg4TBsEeUav1SO9p8pkZS/AsznEg
	 xuhaTCcS9j5GFxMfJ2UyFvRjuexKCDTRhvfNoNgfGCeNBtnCncHx2o2bGmmbWNunyph3goWO43mj
	 7X6vQ0roiyYbTlGyVGBhIZsbo3z984pIi1PoaVyR8vP+rwggTcV4uFifTexHdvmQDi2k11Jt1kxa
	 lyQoxdof4rhCIG6XSk48SOayq1korRcPCR8C21qWGy85vIxodhlFvbVTz+a8tA+OO1yYlsv04Pxw
	 pYZEBC4V3EVdcecYQ7+bPOchFpytYpMNTmZEYtRiG+hxLNJO4TX/XQKE0VJddPYY1hvE5X3XfAHC
	 CUQC5fndPcUkgLDn9Dr4ghP36Q1UmjdCYDBxUalLw+GP+II8GD3jK69wEwxM95pWFyMnn4wIJe90
	 HSX2QgQ18ehLerbWC8ZVLaAiSTjg==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Pengji Li <wjjsn@qq.com>
To: linux-wireless@vger.kernel.org
Cc: Pengji Li <wjjsn@qq.com>,
	pkshih@realtek.com,
	johannes@sipsolutions.net,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Subject: [PATCH wireless-next v2 0/3] wifi: rtw89: Support external calibration and board frequency limits
Date: Sun, 20 Dec 2026 18:17:29 +0800
X-OQ-MSGID: <20261220101729.346563-1-wjjsn@qq.com>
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

Hi,

The TCL T20 Pro has two PCIe radios marked RTL8832AR and RTL8192XAR.
Both enumerate as 10ec:8852, but the first is wired only for 5 GHz
and the second only for 2.4 GHz. Their calibration data is stored in
a factory volume rather than in the radios' eFuses.

This series documents the PCIe binding, lets rtw89 load an optional
eFuse map by PCI address and uses ieee80211-freq-limit to describe
the wired RF paths. Userspace extracts the two maps before probe.

Changes since v1:
- Patches 1 and 2 are unchanged.
- Reworked patch 3 in response to Sashiko's review. Build the channel
  tables before selecting the default channel, keep the driver bitmap
  in sync and check channel corrections during scan against the wiphy.
- Filter out unsupported UNII-4 channels and channels outside the DT
  ranges before checking for empty bands. Removing these channels from
  the tables prevents regulatory updates from restoring them.
- Reject an empty channel set before registration. Select an enabled
  channel both at initialization and on recovery.

Testing:
- Built rtw89 on x86-64 with W=1, CONFIG_OF=y and CONFIG_RTW89_8852AE=y.
  The unchanged binding and example passed dt_binding_check.
- Tested an OpenWrt backport (backports 7.2 on Linux 6.18.68) on a
  TCL T20 Pro. Both PCI-addressed maps matched the factory data and
  both PHY MAC addresses matched their maps. Each radio advertised
  only its wired band and passive scans found BSSes on both bands.
- With a test DT limiting the first radio to 5500-5825 MHz, it exposed
  15 channels from 5520 to 5805 MHz. The list stayed the same across
  a regulatory domain change from CN to AU. With only unsupported
  UNII-4 channels allowed on the second radio, its probe returned
  -EINVAL without a kernel warning.

v1: https://lore.kernel.org/linux-wireless/tencent_2A3B66752E70535FA76D5E25D2FE00B55509@qq.com/
v1 patches: https://patchwork.kernel.org/series/1249200/

OpenCode assisted with the implementation, testing and preparation
of the patches and cover letter.

Regards,
Pengji Li

Pengji Li (3):
  dt-bindings: net: wireless: Add Realtek RTL8852A PCIe devices
  wifi: rtw89: 8852a: Load an external eFuse map for PCIe devices
  wifi: rtw89: Honor device tree frequency limits

 .../net/wireless/realtek,rtl8852a-pci.yaml    |  47 ++++++
 drivers/net/wireless/realtek/rtw89/core.c     | 148 +++++++++++++-----
 drivers/net/wireless/realtek/rtw89/core.h     |   3 +-
 drivers/net/wireless/realtek/rtw89/regd.c     |  11 +-
 drivers/net/wireless/realtek/rtw89/rtw8852a.c |  39 +++++
 5 files changed, 201 insertions(+), 47 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/realtek,rtl8852a-pci.yaml

-- 
2.56.1

