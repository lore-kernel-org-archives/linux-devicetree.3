Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798147577;
	b=jM0hyV/4vgJjfJdCwXHKZcnIdUtWnRAw8h5uiCwrzB8xMKdWldmDwzH14iX4TAZD5nTJ
	 NO++IFz2DliQgJqUi5ap0M3GboPmJOpSTk23XF4eErP7jYmSht/fDYFzJP2rzClv+yq6i
	 pZ2zM6WqGpOLFJ0F9QwIyYvxG6XlmKXi3TLzWkzhinFGG01GaYsRef42XtzzR0hBnqMxw
	 Mqp735LVRIGugnDfvt+ye/4gM9Zxpjugwbpb8IkPDBlAuMIAad82/qXFFtNQsmabutDk9
	 HOHLtKHTYrtxWdQqLHQ1oT2DmrGnzlLilkK9pPK2jqAVpHJkdTIK19JFcdOAraPHuxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798147577;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WoMR3otRNj+R6d3kv9w/WdBltqpN17F/IK7NdSOjoAM=;
	b=NayY8lg/TixDiXz/RkdKJgdIRSiYaBH89y4HU2e8u09lgNwiJsT4ZFoUBwLXNCKThqkY
	 HllAiPHs7iUPKVVsu1cXIWLXn5ZDBtuIo1CpZIzhsXEUxPiUo7uQ6v0uxql7DLRwD8sX8
	 HINywOnyoXcT800O/kuq1Oi0yW5sD6W1TCsNVDx7WorIsgnaOa+1gxi0vlB9CiLnCeppP
	 bLoKRTK3I6EynnSe5WfpdU8QuMG0RCgKsh8mTdgsdLX3IEMqRoG8616isBOQkF0XR4Zfo
	 ILIpRztraJKruWUOJFAPyoYMDS6fd8ABOeA3pyfLq75U1Asw4aCJAHzJHAvcgGdigZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhh4EsnA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C716606A31A;
	Thu, 24 Dec 2026 21:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhh4EsnA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798147576;
	b=XQCnBpHcwpVn7hzTIhyXZ/SXumW41HgZkFavDJxvgIs10Za9+Dc8HlIRWLY150XOdrYS
	 H6NrUNNwOPkg1t0RCcELMBSdvBhXzxlP7mHdGPDHO4lWWmjBa3+aUhzCC5ZhcAlE3MLZi
	 luh34eUFAQiShUM+HCeTFCUmDFMY2sVNt0xwW6n9sMPrxPiaW+gIv92nxqDhwQZJrKOjV
	 md50zSQ8RDHltdClFcej4V3wMJsQ10SbDLe1HLkfsd8qV19qogHtdACPK98QybFvP79Il
	 gcQ5xnOaQcr9XJ4XoZGXg0xaujeK2vF225L08v/HC3FF/31o1Hd9Z8Mv02lb2/1Q2ow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798147576;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WoMR3otRNj+R6d3kv9w/WdBltqpN17F/IK7NdSOjoAM=;
	b=1ef4n+uCwhz99/yRnEQbIm4UAZ4TwHaIQvK/FMrqFaNlke1BeiV0iPLwlfZQNB2YHP37
	 EPxNtGIVejEf2ILsVQjC+dlsjd2+IKLkbKPGJPE6QdJLv4AMVUWJmB2yyH1Ky/T1UdLwW
	 YL04DO/1xZVF25lxlhyGSGYyoNS5Lzp3fn9vEZvdUDfOHE6SItyHTdwQmbCbI/DFJ+aQV
	 Ttvfhyqe56zDrdtw6b8nNK3KIr2GxUtIgHqxs1dAZkC8HClTnvnzWVxzAd50Yk2LSV4Ea
	 UFrrAPo/Xmw+2ZttNFohiZbdlqsK77YVytOs13w+HmjkED+ifep4jKArmXJ6tPpbAxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 780FF1F000D9;
	Thu, 24 Dec 2026 21:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798147576;
	bh=WoMR3otRNj+R6d3kv9w/WdBltqpN17F/IK7NdSOjoAM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Nhh4EsnASHWXZAd7KZoz6k+ipLK42BGhoKd38obOLXDKpiqrg+B3yppHTlkGuLb74
	 SvUKC3sfnwun6ngpagO/T+VMRUOY4MBLxLmkE+G0O4GPkZmYTUHYLNDgo3RifVh2bO
	 xobOcEH/XIOeqptUclnJ5LIUupd2P3+gBnktshimFnWNx0s/R1iTKs5Tc+LpSQ/79S
	 l5y/qnTniUlCwl+HAuNMOhn+YIFkTjEWneuvi3j14Yu1gnsTUhmKSlJrOfRX1tIbH0
	 DxltYJAESZZ0nnNM340trQvkdV0lQBvao4reig51PbbPIyWySLFVywbXPYRjzcOCzg
	 soHjOBmUDR+ag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA172576A7;
	Thu, 24 Dec 2026 21:26:15 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Thu, 24 Dec 2026 22:26:14 +0100
Subject: [PATCH] arm64: dts: qcom: sm8550-samsung-gts9wifi: Reserve secure
 element GPIOs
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
Message-Id: <20261224-gts9wifi-reserve-gpios-v1-1-5e55770ec641@dxdmail.cc>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQ5AMBBA0avIrE1iGlVcRSykRs2mpCNIxN01l
 n/x/gPKSVihLx5IfIrKFnNQWYBfpxgYZc4NpjINGVNjOLS7ZBFMnOnJGHbZFImsb5vZdWQdZLw
 nXuT+x8P4vh8UWle8aAAAAA==
X-Change-ID: 20261224-gts9wifi-reserve-gpios-115c86d79157
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Nizat Mikayilli <nacht@dxdmail.cc>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798147575; l=1332;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=+xzdR6P5cbUMnsnrurF+/yI8hRThruDgtt1jL8cQqz0=;
 b=loEgpv4DIN7QEUKKn/YdcVCNGfQMjDMczBBb9YlAfkf3rBWPOFcBp08Xov09CzOk2NYjvFw5Q
 JcOHqicXjyICwTD8YniBL1nCEhvtL+ElhGW5j1NAOuTX2YQGQcrYREa
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

GPIOs 64 and 65 are the I2C bus of the secure element, and Samsung's
Android 17 device tree reserves them.

gpiolib reads the direction of every unreserved pin at boot, which can
crash the board if the firmware protects the pin. The tablet boots
without this change on the firmware tested so far (X710XXS5BYA5), so
this is a precaution for newer firmware.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
index 4416d481eb76..ee87f2926185 100644
--- a/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
+++ b/arch/arm64/boot/dts/qcom/sm8550-samsung-gts9wifi.dts
@@ -874,7 +874,8 @@ &sleep_clk {
 
 &tlmm {
 	/* GPIO36..39 (QUP1 SE2) are owned by TrustZone, likely for the fingerprint sensor. */
-	gpio-reserved-ranges = <36 4>;
+	/* GPIO64..65 (QUP2 SE2) are the I2C bus of the secure element. */
+	gpio-reserved-ranges = <36 4>, <64 2>;
 
 	bt_default: bt-default-state {
 		bt-en-pins {

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-gts9wifi-reserve-gpios-115c86d79157

Best regards,
-- 
Nizat Mikayilli <nacht@dxdmail.cc>


