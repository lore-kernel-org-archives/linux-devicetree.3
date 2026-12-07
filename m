Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680679;
	b=kLMEK65bK5gH7nuulfvbzckVcp/dp/7qeI59wDSuImewvA6MCGfPRnZoB5cN3ZRkAxF+
	 HLUZrbion3xciHj3KZcPjs1mmAHpgKrz1xZamSBg9UL4beXKATq/6pYWeYppa0VWg1BsC
	 ZLDDl3nijdJ2wLoW3pxizpPKl8gs3JI3nv30hNweRXUanB2m0ROSa22pVUEcw0LBabLwn
	 AFBJwNxwtl+w3uxJAFiR4rEeCN28ctXKA+TlFyzjGG+ZODnVGHoFHiKXzyLgAFTDQZMq2
	 wSogAK/WL60+h1yvl3zjEoQ/JwaxBUBLG5P26/2FNhlScC2hDOtUktw5PesxjNRbovQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680679;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/mpxPWZe7v7P65k879mj/m87X7E/32LRiAlBo/l0QN4=;
	b=LvXfKvqMAg24rfnTyouUgYuHOdWLNfy+S/tfbzboUIXUyjZQdwdy3WURwHaokZj9h4lP
	 glodFfg2CRSbfxtLBKEfJhxno6PIJ6LXmlApVpGdezbnoGtZgQPUzO5x/kt3+xWdvPVkZ
	 sJwT6YSjELqV5hn3tp18XqTmsYduQHLORuCPgeFED6fzSKyBu1qJ4g/JQAruc646Pv+6M
	 zcDhhtkl97DtPAqANEKXNdvY2jP5jLS9KqLo/eljCFa+rNUrF4Ts7/R14hoGUG822qae8
	 VIbezvUAxD7Pe3VtHyDlPLLYrp8W0d/R7SCBMcCXIvkb6gc94ulQ4V/PpQASYlRrPCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwjo6HIv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08137606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 21:57:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fwjo6HIv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796680678;
	b=JKdL9+xrKhJiD8CbHAPNAE4+aAyz85m+WHWvdnLJ9mF/pQT5HV97zkB3yc21C2yZlsZB
	 Rr9V+cWWb2mRkTlgTT+IYbsYBRy6lH+TD/6wbD3I8ol6u3Iia4wNG/RXZefUeOJAD9eqZ
	 aikXhwqBwnjcHkfr9GasGDI4qDoxqjdosS6zaiwgq1d/FoWgF5FGZD8wdjzBJbIv26CfC
	 Q1lQ0poBCuem82OiYeK/zqJwqhaTkYD5jGiICo8LLADPw0h8UsNqFv5+xoEM0feVrgTLa
	 XKxkYq1zSyFlywrhPBh/yv1hxv9pLfZWgYdqZj5YnHoJUjCBjScgpOJ1Mhcz3mUkqjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680678;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/mpxPWZe7v7P65k879mj/m87X7E/32LRiAlBo/l0QN4=;
	b=LC4rQgDwUKUc5vYX9xvDVHYpDYeSfruzN9tW0j3EJuUg8EoKbLXyXXsp49tYCjam1ck5
	 y+FnbD9Z0UfRv89YOPHuFzB8fppaLVZsdQdKUHEAHX3kVzK9oM5GhjATMpkrpIxXXvqy6
	 PGMwdXFQMO1bYfNk/RQ5GxGUVJIzx4w7M0HiRWzkoaY0QomPm55YLIl1ZK+mCasgYuRzr
	 SdJWXzjtMlj7VpbqtQBP7pYCLbyVazaIvLzIu/dKrDV4bwodxWAd5JNfaEu7orhuTNufO
	 KvJCQApxjHBFU0Ssxn5CweEGa31dBufm3kBAlqRSsoXF61rrOabRcQOeUGOMB6QUbmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1E8531F00936;
	Mon,  7 Dec 2026 21:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680678;
	bh=/mpxPWZe7v7P65k879mj/m87X7E/32LRiAlBo/l0QN4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=fwjo6HIvRGtLcYxogxoL+ATIyFVQsQY1fadmpqoXR5RVVXLyl+LqmXAF1IjgFYsiE
	 qPcHZ12wMPRW6SMFZpTVKfMnlvTPhJEkROAtILzI5IAJKiRGFm9qRWQC6Ly2ylP3lo
	 Lw/rBsvrYL0CnM8mnqrRpllsIr2tGJF+7lEpdKV4TERzL2VUbu0jamI4kiIeZbwVuf
	 RVOE14/WHLCBSbIVhwTaOd4sVnFqT6QzS1MkwPs/zpo0XpDCN6pL/NVBdSpwAJjYJu
	 qWu3IbyB6sNUPPvn9kwOeAt//6AsNnSZhS21ugCdmoykLT1m2syvgFMr4Ip2+/PVpB
	 opO16EBKD43YA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6977850F38;
	Mon,  7 Dec 2026 21:57:57 +0000 (UTC)
From: Joachim Eastwood via B4 Relay <devnull+joachim.eastwood.gmail.com@kernel.org>
Subject: [PATCH v3 0/2] arm64: dts: rockchip: fix hdmi on
 rk3588-h96-max-v58
Date: Mon, 07 Dec 2026 22:57:14 +0100
Message-Id: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf8V0bU3bQQFX/ocxprQDjJGHLaKG8
 O9SjNGNLk9y7zkD8+gIPdsuBuawJ09NPQEsF8yUui6Qk52YKaE2Uso1tzde2or4peWZI1vgUXe
 dNiXXYNIIdKQNAJvurcOc7rN6f3ixv2YnNF3whUVJvmvcY273MuzemeR3ppdccIRYpEpkJs5hV
 1SazivTVCxkevURKSH/iNQk0kIYQAUiSZNv0TiOT4BE3j8bAQAA
X-Change-ID: 20261115-dw-hdmi-qp-bridge_attach-a3c943a4ac33
To: Heiko Stuebner <heiko@sntech.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>, 
 Viktor Oreshkin <imselfish@stek29.rocks>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, 
 Joachim Eastwood <joachim.eastwood@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796680676; l=1955;
 i=joachim.eastwood@gmail.com; s=20260701; h=from:subject:message-id;
 bh=L/p1sDIsOuTI/+MR82kdteTa2udLkWE2Urfy5SBlmYM=;
 b=M9zB8HIDupZfpmhEchOUXP2byzn8nRaI6dpZgJ7J4J3cdIb7jrTmZqazVe4mhY4Q7Et4MYAQl
 3ADmXBLI6g5AgDgeUsQgljhaE7mitZbeUs2KbeB15GEj8o4wdX77PIl
X-Developer-Key: i=joachim.eastwood@gmail.com; a=ed25519;
 pk=ZN/8xWtdYaSd5oEfloYSZ1a+/ri0n0VZqjlEeHlbXFU=
X-Endpoint-Received: by B4 Relay for joachim.eastwood@gmail.com/20260701
 with auth_id=846
X-Original-From: Joachim Eastwood <joachim.eastwood@gmail.com>
Reply-To: joachim.eastwood@gmail.com

This patch series is an attempt to fix the broken HDMI out on the H96
MAX V58 board. On this board the on-chip DDC controller doesn't manage
to read the EDID with the default pinctrl settings on scl/sda pins. The
root cause of this is not known.

It was noted in the original submission of H96 MAX V58 [1] that HDMI was
untested but was assumed to be working. This is not the case.

Patch 1: Enable pull-ups on scl/sda HDMI pins to make EDID read work.
Patch 2: Enable HDMI sound on the board.

Tested on both an old Samsung TV and a more recent LG.

Also note that there is no schematics for H96 MAX V58 so it's not
possible to see where they screwed up the design. No other board in
mainline require this type of workaround.

Based on linux-rockchip v7.5-armsoc/dts64 branch.

[1]: https://lore.kernel.org/all/20250108-rk3588-h96-max-v58-v2-0-522301b905d6@gmail.com/

Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
---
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

 arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
---
base-commit: e42edb4815efdd4bc402d99c409ae494d0f52c53
change-id: 20261115-dw-hdmi-qp-bridge_attach-a3c943a4ac33

Best regards,
--  
Joachim Eastwood <joachim.eastwood@gmail.com>


