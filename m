Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936374;
	b=ADFTolZ4ESQgkwWtieqm4/VcLblEvh5eno9nIf8Monr/RzVXBLP4rXKkP5XGrDvCaN2p
	 JMnxfAST3VpyKoOhnPlRKBGdkewxWuQ55s9H/hheKQJH/KHx0w21OFjGmsR4vEMEjQtR0
	 4E4djQjDKHozaKU39qNJhmy7qz182rNpvPvWtOrsgb7hndIgtYrAZBjQookbedDv0wvlz
	 8NyQVSFA7oMm/zrrch39jyYrAwZQhXfULgjufcZqlKHytOkPzmS69vOrOqKvyOWXyikqC
	 qcRHZ1ccrN7gmRXTlShI3Ht1PcSlxVLlZGZDwO+yJDMb9Hj7Ci6TgfsrNjiLMLH758w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936374;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=d+HLGtFDGxzO1Oqx3+2XcTxos3yjDOC206d/3IazLu8=;
	b=PFA3onzuV9BqG9v40D0Nt8IBhbPYpJJd2nUXyJ+fSAAKbAVOrzsV+VQ3wdOM4uCmBQFc
	 1BS1E8hbcBMggeyFRhkNi9A1osLeikD2slYDgU31PutOwAw/H2nXXuiDIICpgWzmfq/GV
	 PLM/vhaocCxUhQcUS6ayIj/t9oSswA/mkGiQwo/LL4WaAv+eKM/oSQfMHudfXyGqFZLdt
	 3uzO8nAVswFNPNuDKF8FcxM7IW3cEdJfknOnWsgtpKYd9SIyeuAAkDSHsjOAF5qw6vvfH
	 5HdmpUzUORSc/+DbD3prbPDHopjwnCr/SsGPyOsTw+YQ6AH5iGxsRDSRIv8lDf3L6ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erotmNY5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13C46606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erotmNY5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796936373;
	b=JC/k6euBDhzk1jj2fRkePzy+PkZjOuGHyQsTFpofIxRP3DRjqSnCjG7W+s2AFtUuTSz9
	 xnY8XUg+hQf6GXc7etLb00MxX3d9mVODcaWfYvp7utQ1NQVwUMACX/e0wW9KNwP85qeL0
	 sA//vrMECVkMUZQz6mrlMjZNVJ/2lroTMrd04nQUETHYYTY4Jc0TQHFaBwcG92kVqWtwl
	 FaEyZxEleeIQcLiN+L+xa6umjPn4B5hWQsSckT+oDUfVRxmMhz5jpPAAornsBxRiAwTl8
	 n62RaqENrmM5S3cqmZne+HDro2L6Oke+BUxt5vJR3FrrTsNBmhzP7k4tw9L3aWYXrtg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796936373;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=d+HLGtFDGxzO1Oqx3+2XcTxos3yjDOC206d/3IazLu8=;
	b=tpQQo8bciCBQrCMmBC/AE+YfvJNqgjBwp7MhVJVHjRLhcqwK4A8s/W8Y8K1xJOi+ZsPP
	 di0L5O+nqCYcOthd1uYL2KjEPHJOCEXbxqPuVUqAP5GktEEdO9L8rLrYaGGmY1+7YufxF
	 a3c6F84ysQQYqgI9rLMn6DAnGv0+rxI3yn4dXM287+cjNaFyFWPo/uqCFgGBunH0QpbEX
	 mMzhJASn294Z4o8rvPziUCTDYDCpUteECe9GmgiqHS5XQwM38swk1RuFjAI+MgMgKqoWQ
	 BGX4K0s692TwZgYrYlQQhT0xs+0F6rzG+ckp53RjOrxexaT/C915Z+2lRjwy/z4nKsQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 55D401F00A07;
	Thu, 10 Dec 2026 20:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796936373;
	bh=d+HLGtFDGxzO1Oqx3+2XcTxos3yjDOC206d/3IazLu8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=erotmNY5vKdFXeipS2lCjacwxJk1wy3nBR3oo/34af7ZwKxeP65kkHJM7C76wIdKX
	 9nb7hFDtVi+Ah9eoLeGb+OGE4uHHbOfwZQ1xlOHT5eSuMblXjXL5+45LvCN7G6UEwp
	 VjwC8Yaz7eIyVExb1A6dBy6+nvxRGnrgfa8QdOyWHGMnRLmQ9HnvFNFChcXYbS/Tyi
	 aM3Xw7jUKrhOFYVrQXPrFRGZpIJgslnRecILa1cRPU+HOZYxD0yxfoxhx0naBD3lbK
	 XXLnftVDZL0VS5vaXby+0FPUqNAHwIy8Ci5YIX3j2MtnsWHQ0qivAbEFvvz9++HUQI
	 Q2mJN1w06ltFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D648E522E5;
	Thu, 10 Dec 2026 20:59:32 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Subject: [PATCH v4 0/2] arm64: dts: rockchip: fix hdmi on
 rk3588-h96-max-v58
Date: Thu, 10 Dec 2026 21:59:11 +0100
Message-Id: <20261210-dw-hdmi-qp-bridge_attach-v4-0-f68ba87b630a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33N0W7CMAyF4VdBuV6QE5c15WrvgdDkJm7raaUs6
 QoT6rsvBU1Dk8blkezvv6jEUTip7eqiIk+SZDjkUTytlO/o0LKWkLeyYJ+NMRsdTroLveiPo66
 jhJZfaRzJd5rQVwVSQR5R5fdj5EbOV3q3v+30Wb+xHxdvuegkjUP8urYns9z9ZNz/mclo0IwlV
 BZqXzb40vYk72s/9GrJTPYXsmAeQDZDBOCRLYKr3F8I76HyAYQZAudCIFttAjf30DzP33sHD2h
 kAQAA
X-Change-ID: 20261115-dw-hdmi-qp-bridge_attach-a3c943a4ac33
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Viktor Oreshkin <imselfish@stek29.rocks>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796936372; l=2520;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=+71qUtbXhO96IA4YzqUZLdIQHXuzcZBzwXeHPZqxm38=;
 b=BKTxMw8yp++wC3LfaLFqehteakyFNipdvBpEPrHLD6Luc79A2oOF3zoczBZMhywhqoW0jryjO
 20tjjxgjIiNBNRGKPUE3vnMW2N8uRX/vKXHOEznQUp8uBQsTYLn3Pyn
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
Reply-To: joachim.eastwood@gmail.com

This patch series is an attempt to fix the broken HDMI out on the H96
MAX V58 board. On this board the on-chip DDC controller doesn't manage
to read the EDID with the default pinctrl settings on the scl pin. The
root cause of this is not known.

It was noted in the original submission of H96 MAX V58 [1] that HDMI was
untested but was assumed to be working. This is not the case.

Patch 1: Remove Schmitt trigger input on scl HDMI pins to make EDID read
         work.
Patch 2: Enable HDMI sound on the board.

Tested on both an old Samsung TV and a more recent LG.

Viktor Oreshkin: Could you please test the first patch on your side to
                 confirm removing smt on scl works for you as well?

Also note that there is no schematics for H96 MAX V58 so it's not
possible to see where they screwed up the design. No other board in
mainline require this type of workaround.

Based on linux-rockchip v7.5-armsoc/dts64 branch.

[1]: https://lore.kernel.org/all/20250108-rk3588-h96-max-v58-v2-0-522301b905d6@gmail.com/

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
Changes in v4:
- Use label override on scl pin (Heiko and Sashiko)
- Turns out that pull-up is not what makes the DDC bus work. Just
  removing Schmitt trigger input makes it possible to read the EDID.
  There is obviously something wrong with the signal integrity on the
  DDC bus on this board.
- Link to v3: https://patch.msgid.link/20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com

Changes in v3:
- Drop DRM patches since its possible to use dw-hdmi-qp internal i2c.
  Thanks to Viktor Oreshkin for figuring out this.
- Add patch to enable pull-ups on scl/sda.
- Link to v2: https://patch.msgid.link/20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com

Changes in v2:
- Select DRM_DISPLAY_CONNECTOR in Kconfig to prevent a possible eternal
  probe defer (Sashiko).
- Rebased on drm misc next
- Link to v1: https://patch.msgid.link/20261118-dw-hdmi-qp-bridge_attach-v1-0-e370920bc7f3@gmail.com

---
Joachim Eastwood (2):
      arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
      arm64: dts: rockchip: enable hdmi sound on rk3588-h96-max-v58

 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 13 +++++++++++++
 1 file changed, 13 insertions(+)
---
base-commit: 3130811628a9e030116ea98c9802da48f3a0ba19
change-id: 20261115-dw-hdmi-qp-bridge_attach-a3c943a4ac33

Best regards,
--  
Joachim Eastwood <joachim.eastwood@gmail.com>


