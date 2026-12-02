Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204050;
	b=mLRE+wsgA3xoWxhIfs5jxpuR0hab4is4COHyeW4REQjAy6yY5tKvxf8GlKlMQNvQHt0r
	 01N9D2z3F5DKN6sr4qLCDV1ywQvsb/XwxuqR6cEXzG4Qn9PRSA5KL0kphUS09OdN2tJCn
	 EYKhbVMp4i7+mu+RZhyZ6SBOGhczR8HCDHAFztjAcvVAdUlpBKsp/qoDPGWyt7xdcvezA
	 qzmOsrAUT+/ACUDRtvpn4LoLvCXemIZRZzxfUDGTDGOCMQpw6mb8fzvCx78jgCUYrxNK8
	 VM06oY3OXLKp+u78ukQZw4C1ZjMDU5lwB5bCDcwJM6hSvY9dajmM0hfXyCYK05Z4TGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=457jysOGGXymIXAxCwuB2C84bZYhQVXd7rpG/34iWsM=;
	b=1A5LRa0joTgfITZjrMSNpFvWf0sGt9kflrOn5k1Nkn6TiTs3oakEoLDPvWhUTmyiVNv6
	 ebiKdM/Bv/kx36Vuw3+fSlTto1hgQxWn+vrBD55NGAfkKMSrO7yBqUnxw06PvKmZg3Fjs
	 i2OBEOY9e6c8XrnHh9DBr8TbPtwna4CMSoQl4+E+lQEb0dG0ESPfFKmaBppSgK1CXvuA6
	 sQw+bQ3TbfhEEqXSG6UJyD4pvNvPwU6gXXIwDjLZUloRJWJ2zNbX3FWMEMUH4CutEPTRQ
	 dpn6YmDEeqnwDYSyVmaGQ4/4ZEwWaxKHxNeq2EKHfmO9vIRKenHq8fMaPqD8li/8R5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhfYOtdY;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70AF6606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70AF6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fhfYOtdY
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491846221ffso11202263f8f.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204049; x=1796808849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=457jysOGGXymIXAxCwuB2C84bZYhQVXd7rpG/34iWsM=;
        b=fhfYOtdYKApVgcNKpI9TaMnfXLc8ApvhCBCgZBSgQ8D8baiXnpN7eOe/0/r0vl3dnE
         t0N9lJqiN1A57NauWjUaIbdoDObsMJsJsodKuQnUtHdV/hCxyTv45+JEW5I7Y9W1DK4J
         tmhDodHGuyMN1dldZXxOMpbA8lDS5vs+PBSXw7nzV+psj8SS9lshUmEjkSPe57PYMELS
         W4YICmZlTer2dEx6fzuuB6FrAaW3xLFCLqUtv/UU2zvvjIkWHaccDQi8aGVZ2/X1zNYy
         0/7KozAuqQqWDam2ueZODPSC/6EFnuK1a6U2zVvv8QCq70wVeHSyWMckmUJXFrhPaJiU
         Ct+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204049; x=1796808849;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=457jysOGGXymIXAxCwuB2C84bZYhQVXd7rpG/34iWsM=;
        b=B2fujaCymnkztOC1Q6KiPRKlxkYJwxci68rdR20CQipCFDGuXjOSmu8Ou0MplqzQP7
         CEl/td+tKsoiCsKGVZnZBcqU0IPYTDQK7+0bA+uQD+1q/PYmuzT1Kil11WDKSkVeU4TJ
         5QX41WfLUvQeKC494c+A2YfzsWS19KnhpkzwOCT7RiLVRFf7GEjZU9RnJJBeBuP6o4TD
         6ka+xKP33xvBxhaIvRlYuLeTQLWW1zjLvRQy0hQ9IbteKrypmz3Brys/BxvK8toMUyib
         IdNbUFJcX6Gdgk342ces2ayMzbMbw2gWqKpfyb8b6sIP8T3zAZnzHeocDqeJ3lzsJcWG
         eITQ==
X-Forwarded-Encrypted: i=1; AL+hErGCYuwAn3fP9NmiRthMKwZkY8Ymcn+kFodVcezYBzNwkmMs8wgxC1LeShLllU8B+D9dir3w/DT4Vias@vger.kernel.org
X-Gm-Message-State: APuU4Z8gKoLY/5VIUFJupz5eVl4w+AY6ZmBhoWaVuwgXw3FH8pv+fwjI
	JADbN2b1CRzqRBP9G6CgEVqymg5MAt99IMwZw6j/uwjDate86HwzXNM2
X-Gm-Gg: AZFdTZcx/Ee/ja5giQign5mn8mJSNItVZEC0AyF4njeObTZtFJQHvi9HdamtfwY8SQ8
	WeCPwOL8DudQ8rE5hgttViVODwMQH6mtfH068wMCwkULikGeo8Zyma0T6Q019w3zuECppFYvJCl
	e/2mAKHqzfoIQjMr08WN1ghxKPd0Izfi8NtWgnD8ZmblrXrTenIfjhj4EigIBFddSU3EoYi2H8s
	JM25mVpPNSqpNg64UWlZl+1aeJPeGyIjx40gq7vbC9RhkeKQWO9Qpkkm4r8y4j50632lvXOLvRB
	TYoU00c8SYBOu5JfNyBcCIAAhF7fjWGpAZTnRrpuve624k2r68XkQMJ24SGRtiAE/LV5yQVEunf
	T1xPoByN4VC9bs8Emn1neVsU/lN7iF1n8oNWUr5gFsoLOAZneRAWq0xCXe16pzWajBSN1BUxcXC
	jItowI2S0cZr+p6DGEZh3035mJYP+RNlWbUYKK/8az5cPowL1hLlrgDKh9POAgAC/5wQhvGMTRW
	GaPfwhvD+rIkWoKcCi/fsMYsEvKJKQVnJXs97yW+JTOeIwFACuLOcLEkCfi0iJSEBv4cE1LCM1u
	HZ7j7cN2X+lmTUQ02H7dAyMtY5KlczRESS5+mb1QvTkSYPlFKGYUgQsnhIAOYy6KSuaAPs93WnN
	MmG1dhmpfmoGlz/2kPqETGr8sgy28FTKG/S3UoF2hDLJ0vS5I8o3r1DnNhPKPf5qzhYB6voWY5B
	0=
X-Received: by 2002:a5d:584f:0:b0:4b9:8ac3:f5fa with SMTP id ffacd0b85a97d-4b98ac3f6d5mr45971998f8f.48.1796204048525;
        Wed, 02 Dec 2026 01:34:08 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:08 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 00/15] Add ETHSW support for Renesas RZ/T2H and RZ/N2H SoCs
Date: Wed,  2 Dec 2026 09:33:41 +0000
Message-ID: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Hi all,

The RZ/T2H and RZ/N2H SoCs integrate an Ethernet switch derived from the
RZ/N1 A5PSW, but with a different port topology, additional clock and
reset resources, and different tag control-data semantics.

This series extends the existing A5PSW DSA driver to support the ETHSW
variant while preserving RZ/N1 behavior. It adds a distinct DSA tag
protocol for ETHSW, selects switch topology and tag protocol through
SoC match data, handles the ETHSW clock and reset resources, and applies
a management-port frame-length workaround for an ETHSW hardware issue.
The binding and Kconfig entries are updated to describe and enable the
new variants.

v5->v6:
- Dropped the fixes patches which were part of v5 as they were posted
  separately (and now are merged)
- Patch #2 is newely added to fix module alias.
- In patch #3
  - Squashed the kconfig changes into this patch
  - Updated commit message to reflect the Kconfig changes
- In patch #4
  - Updated the comment to clarify the SWCTRL port speed selection
    mechanism
-In patch #6
  - Added reviewed-by tag
- In patch #11
  - Squashed patch #15 and #16 from v5 to limit the number of patches
  - Updated the commit message
  - Added reviewed-by tag
- In patch #13
  - Squashed patches #18, #19 and #20 from v5 to limit the number
    of patches
  - Updated the commit message
  - Dropped reviewed-by tag as patches were squashed and patch #20 wasn't
    reviewed
- In patch #14
  - Added comment about TX_ENA being kept set on RZ/T2H
    of patches
  - In a5psw_setup, explicitly set TX_ENA while disabling RX_ENA
- In patch #15
  - Squashed patches #21 and #24 to limit the number of patches in
    the series
  - Updated commit message

v4->v5: https://lore.kernel.org/all/20261120002549.1908299-1-prabhakar.mahadev-lad.rj@bp.renesas.com/
- Rebased on next so DSA_TAG_PROTO_RZT2H_ETHSW_VALUE is updated
- patch #4. #8, #9, #10, #11, #18, #19, #20, #21 and #22 are new
- Added RB tag from Rob for patch #5
- Updated patch #6
  - Replaced the patternProperties expression
  - Added maximum constraint for reg values
  - Updated commit subject and description
- Updated patch #7
  - Rebased the patch due to previous changes in the binding
  - Replaced the patternProperties expression for ethernet-ports
  - Set the maximum constraint for reg values on ethernet-ports
  - Restored the RB tag from Rob
- Updated rzt2h_of_data to match the RZ/T2H hardware configuration

v3->v4: https://lore.kernel.org/all/20261104182105.1102555-1-prabhakar.mahadev-lad.rj@bp.renesas.com/
- Added new patch to DT binding to restrict to use only ethernet ports
- Added restriction to validate the reg property in ethernet ports
- Restricted the reg property for ethernet-ports to maximum 3 for RZ/T2H
- Added RB tag from Rob for the DT binding changes
- Added return value check for of_device_get_match_data()

v2->v3: https://lore.kernel.org/all/20261014131906.990077-1-prabhakar.mahadev-lad.rj@bp.renesas.com/
- Added new patch to restrict ports beyond port@4
- Added a restriction to disallow port@4 on T2H SoC
- Updated commit message for patch #5
- Fixed typo in commit message: swicth -> switch
- Marked of_data as const pointer to avoid build warning

v1->v2: https://lore.kernel.org/all/20261001154326.754314-1-prabhakar.mahadev-lad.rj@bp.renesas.com/
- Added RB tag
- Fixed review comments from Vladimir.
- Added info about the IP issue and the workaround

v1: https://lore.kernel.org/all/20251121113553.2955854-1-prabhakar.mahadev-lad.rj@bp.renesas.com/

Cheers,
Prabhakar

Lad Prabhakar (15):
  net: dsa: tag_rzn1_a5psw: Drop redundant ETH_P_DSA_A5PSW definition
  net: dsa: tag_rzn1_a5psw: Fix RZ/N1 tagger module alias
  net: dsa: tag_rzn1_a5psw: Add RZ/T2H ETHSW tag protocol support
  net: pcs: rzn1-miic: Select ETHSW port speed through SWCTRL
  dt-bindings: net: dsa: renesas,rzn1-a5psw: Reject the "ports" node
  dt-bindings: net: dsa: renesas,rzn1-a5psw: Limit port reg values
  dt-bindings: net: dsa: renesas,rzn1-a5psw: Add RZ/T2H and RZ/N2H ETHSW
    support
  net: dsa: rzn1-a5psw: Add support for optional reset control
  net: dsa: rzn1-a5psw: Add support for optional timestamp clock
  net: dsa: rzn1-a5psw: Make use dev_err_probe()
  net: dsa: rzn1-a5psw: Get switch configuration from OF data
  net: dsa: rzn1-a5psw: Add fixed frame length workaround for management
    port
  net: dsa: rzn1-a5psw: Get register layout from OF data
  net: dsa: rzn1-a5psw: Keep MAC TX enabled on RZ/T2H
  net: dsa: rzn1-a5psw: Add support for RZ/T2H Ethernet switch

 .../bindings/net/dsa/renesas,rzn1-a5psw.yaml  | 165 ++++++++++++--
 drivers/net/dsa/Kconfig                       |   9 +-
 drivers/net/dsa/rzn1_a5psw.c                  | 209 +++++++++++++++---
 drivers/net/dsa/rzn1_a5psw.h                  |  51 ++++-
 drivers/net/pcs/pcs-rzn1-miic.c               |  46 +++-
 include/net/dsa.h                             |   2 +
 include/uapi/linux/if_ether.h                 |   2 +-
 net/dsa/Kconfig                               |   9 +-
 net/dsa/tag_rzn1_a5psw.c                      |  24 +-
 9 files changed, 432 insertions(+), 85 deletions(-)

-- 
2.56.1

