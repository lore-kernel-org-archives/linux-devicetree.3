Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529655;
	b=xbiq7mbq55naAPm4IK8w6cFhLwUFo20tfyjU93Vv/TcLdYTR6ktdimFcM3aTlw36uCIK
	 cr1HVVENPH6YNPjRfFAaYBo/FvUWKG/FU/eqRhNoeJ6xTnXpX6FZ16UBD4/klEP6jwqRo
	 J469v4NeU3+y3kKOuB2TAhdzGmT6cxf9b0+vWfNeRtTd7czwOCZioFKBzdm6w/x/5F4o7
	 KbIcL0AgnKcToDigKOtehr6e3J8/T7eeFccRKfuLDlKaIR7Z9zQNDE9/zT0vMOX+snmIn
	 EDw+e5VrqxSXnGurj78v5Ww5PGhgGdQPSPVAe8J+EP4MC2GKMGvP44Iz7VwP95zHCog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529655;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=HXskl8RV3Ew0hANW5Ybjk+Yp9uTRZfy3/gf2slkTTSw=;
	b=Qp/ktnsbFg82EjZPJNdG+8j6S05uOb+G/6NAjt/oy4bCbWSp4786ntnVwQLAaGZuMimd
	 gP9W55aimifuQhOW6rahhkKAOSkDYDVBobDL1aGQPd6B7e9Z4l8jbJ2Luz1J4qM75vOZz
	 0LVNA5LreleCjX5nX7IMKb1xoWnqAtmF+3n+71RMLcYNoVa1eCDf/gkd8H4XakOEhIp7R
	 eJ8VLo9K7v0q/W8fP+24J0VvEaSSCUqAflbLxwqElAbY1BryBHgqHHNfXDH2wgpW/9+VO
	 RdmKxjq3CamkiDVr1vTPBJY7mRWOxa+IkA9ypEuPbnE+IAiRmmSpbFYFvtQ2dzsN0LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F1nr/eHu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DFE606A33F;
	Thu, 17 Dec 2026 17:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1nr/eHu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797529655;
	b=OUFNrRWLl4Ad+AKWNIvbzhi6HJLgOXWpGBzrgBIPQLEo+TT4NHo+cCXvqJlYWfowj9BI
	 hRRbATmjHCHffzyTy0NNpaw3ESD9+knMhaCeNgsDmJO8rjJNrA9BXdSzl1EnI28b9kIib
	 7QAVya8HpepIhWVrOjTXQn618tGbPj9BQZ+W4BkucuTHI5CHWgt4ybxIeLDjEtYb9VlYa
	 iwSuzVknuqy1lPsGbr1BLhVqQ6VXlv2z41nQTGS5StJdg8qZ553Y0aJ4juZuwV9tw5oEd
	 qIGeQqpNJPhBQgv7UMR6JGZe8SJHzF/Rfq4TatTpyQlNcj1hhLuauIqlYay1punkD3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529655;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=HXskl8RV3Ew0hANW5Ybjk+Yp9uTRZfy3/gf2slkTTSw=;
	b=lJQmIGfJx5LW0Kje3nyd03kxWZkyMj327KPv9WHQhFxjw11+C68svcumA13vkNghhgk1
	 sMb0ScecP+HAXoqFZ3OD0zwuuKkcs423P4tW4tXe2Bv2xaoJnECG1szhGvhEFmCJNedZ3
	 NbQNjQYQRgOQe83NGMn+/HQebbHuRgD6aE0HLYlRg94Nj6XlCM3GUCQrZBtLZIQeG9Bxo
	 6K7Cz+S9fc4OqXyu4uD4Felko3BCxgZPI6vZnoU1L3KszKpkr+2FFKrjU/NhmBs+kbFhq
	 ujP6Y1qz1iezqJI6xzjGU0qKy3tHyUewb02REJ8H0OM68JJlpk2xVuHg9XaQjZbeQ8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 953A21F000D9;
	Thu, 17 Dec 2026 17:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529655;
	bh=HXskl8RV3Ew0hANW5Ybjk+Yp9uTRZfy3/gf2slkTTSw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=F1nr/eHu2MhWrT8CKRYFkvL/XShM/VwsVCeoLsL9djw6c8RqPNLWlQ+FjaZI9qPS3
	 9fUxldhNa6rf7T767+xOeIKeThxaqkL6uNhm310VpuevMspbsGCkC9tfFOmJcB8j8c
	 Q+X1zbepXkRrTJjZY0iiUVQOkAq7wgKddwIbErt5Us5OQZIfS/zPaipVqUAuywzIHa
	 eCJjqXUWR6r5Y3CYZN3yuu2Pi51eRYLtNfbewl60h71BpMiE1JH38Sy9i8uvmoWa36
	 QmA23CiX+27rDEHGRDbwhSrYOJGc3ekXG6mK0GdZIlima6LWfqGC8NvBgJPrdF60XQ
	 32EPcheg1vM4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E873241191;
	Thu, 17 Dec 2026 17:47:33 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Subject: [PATCH RFC ath-next v2 0/3] wifi: ath12k: the DT
 ieee80211-freq-limit property, per device
Date: Thu, 17 Dec 2026 11:47:33 -0600
Message-Id: <20261217-b4-ath12k-of-freq-limit-v2-0-8aedc1cd6c90@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIADUgJGsC/3WOzQ6CMBCEX4Xs2TVtEYKeTEx8AK+GA/QHVvnRt
 hIM4d0tcPY4u/PNzAROW9IOTtEEVg/kqO+CELsIZF10lUZSQYNgIuWCZVgesPA1F0/sDRqr39h
 QSx6lYolKOI9TpSDQL6sNjWvyHW7Xy3ILIHZ69JBvBvcpH1r6JX951+R8b7/rloGv4FbL2d/ag
 SNDGYbFR1PKzCTnqi2o2cu+hXye5x/DVUPt4QAAAA==
X-Change-ID: 20261208-b4-ath12k-of-freq-limit-cd05d51136dd
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Johannes Berg <johannes@sipsolutions.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath12k@lists.infradead.org, 
 devicetree@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797529653; l=5728;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=3dRU2jdma6tmuSvitIVihjaoWirCLD6SLZ3V0s3eB2I=;
 b=RgBASk+KdkMiLfOFOJbz46/Cc7WAiGb7m9W2cpyW7kmuQiFWrIHp6x+zH8ve5gkbMouqwwDEM
 uv9oz1PMKVcCOZA5SmMhURU5NKG7/Rl1d+eGw50a+AbYZCwXX2ZEGjk
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com

ath9k, ath10k, ath11k and mt76 let the DT node of a device limit it to
the frequencies its front end serves. ath12k has no such thing, and I
need it for an IPQ5332 access point with two QCN9274 hw2.0 cards: the
2.4 GHz card runs as a single MAC, its board data announces 2.4, 5 and
6 GHz, and a scan that includes 5 GHz channels on it makes the
firmware (WLAN.WBE.1.6-01243) assert on about every second run.

This is an RFC because the simple form, the call of
wiphy_read_of_freq_limits() that ath11k has, does not fit ath12k: that
function reads the node of the wiphy's device and limits every band of
the wiphy, and an ath12k wiphy can hold the radios of several devices,
each with a node of its own. The series reads the property per device
and applies it to the bands and the frequency range of that device's
radios only.

Patch 1 lets the four ath12k bindings carry the property. Patch 2
reads it and applies it. Patch 3 leaves a band out of the wiphy when
no channel of it is usable, which is what a limit to one band does to
the other two.

Questions:

- The parser is in the driver, 40 lines that cfg80211 already has in
  net/wireless/of.c, because nothing there takes a node or a single
  band. Would a cfg80211 helper for that be preferred, with ath12k as
  its first user?
- ar->freq_range is one range per radio, so a property that leaves a
  radio two pieces of one band gives it the span of both, and a second
  radio of the wiphy that serves the gap would not be picked for it.
  cfg80211 takes several ranges per radio; should ath12k keep a range
  per piece? I know of no board like that.
- ar->supports_6ghz, ah->use_6ghz_regd and what follows from them in
  ath12k_mac_hw_register() still go by what the firmware announces. On
  the board above the 2.4 GHz wiphy so keeps the 6 GHz feature flags
  without a 6 GHz band. Nothing came of it in the tests; say so if it
  should follow the limit.

Tests, on the IPQ5332 access point with OpenWrt (Linux 6.18, ath12k
from backports 7.2 with the same driver changes). On ath-next the
series is compile-tested only (x86_64, W=1, with and without
CONFIG_OF).

- The 2.4 GHz card, limited to 2.4 GHz, registers band 1 only, through
  regulatory changes and a forced firmware crash with an AP up.
- A limit that ends inside 5 GHz channel 52 (5265 MHz): the 5 GHz
  radio reports 5170-5250 MHz. v1 reported 5170-5265.
- A limit that leaves the dual-MAC card's 6 GHz radio no channel: with
  MLO, one wiphy with the 5 GHz band only; with MLO off (a module
  parameter added for the test only), two wiphys and one warning. v1
  failed there: a WARN in wiphy_register(), and both of the card's
  wiphys gone.
- No limit, and a limit to 5170-5330 MHz, on the dual-MAC card: the
  channel lists, 20 scans per radio with three APs up, and one forced
  firmware crash per card are as with v1.

OpenWrt's ath12k also carries two patches of its own for a pdev that
covers 5 and 6 GHz (the NAKed change linked below, in two parts). By
the code they do not act on the radios tested: the dual-MAC card has
one 5 GHz and one 6 GHz pdev, and the other card is limited to 2.4 GHz.

Not tested: a wiphy with the radios of more than one device, and two
radios of one wiphy in the same band. My boards have neither, so the
parts of patch 2 for them rest on reading the code.

dt_binding_check (dtschema 2026.9) passes for the four bindings, also
with the property added to their examples, and it reports a value of
three cells there.

The patches, their messages and this letter were written with Claude,
an AI coding assistant.

---
Changes in v2, from the Sashiko review of v1:
- Patch 1: qcom,qcn6432.yaml allows the property too; it sits after
  the resources of each node.
- Patch 2: the frequency range of a radio is narrowed to the channels
  the limit leaves, so a channel it disables, at the edge of a range,
  does not route to the radio. A radio that the limit keeps out of a
  band no longer sets up the wiphy's band, with its caps, before a
  radio that serves it.
- Patch 3: a wiphy whose bands the limit all empties keeps them and
  warns. With v1, wiphy_register() refused it and the group's other
  wiphys went with it.
- Not changed: a limit to 5 GHz on a pdev that covers 5 and 6 GHz
  leaves it no frequency range, so it does not start. ath12k sets such
  a pdev up for 6 GHz, and the change that would give it 5 GHz as well
  was NAKed as unsupported:
  https://lore.kernel.org/all/20250313-ath12-wideband-caps-v1-1-23ac4247cd8a@8devices.com/
- The AI disclosure is in this letter only, not in the changelogs.
- Rebased on ath-next.
- Link to v1: https://patch.msgid.link/20261210-b4-ath12k-of-freq-limit-v1-0-c20839fbc8f5@gmail.com

---
Christopher Griffin (3):
      dt-bindings: net: wireless: ath12k: allow ieee80211-freq-limit
      wifi: ath12k: support the DT ieee80211-freq-limit property
      wifi: ath12k: do not register a band without a usable channel

 .../bindings/net/wireless/qcom,ath12k-wsi.yaml     |   5 +
 .../bindings/net/wireless/qcom,ath12k.yaml         |   5 +
 .../bindings/net/wireless/qcom,ipq5332-wifi.yaml   |   5 +
 .../bindings/net/wireless/qcom,qcn6432.yaml        |   5 +
 drivers/net/wireless/ath/ath12k/core.c             |  48 +++++++
 drivers/net/wireless/ath/ath12k/core.h             |   7 +
 drivers/net/wireless/ath/ath12k/mac.c              | 148 ++++++++++++++++++++-
 7 files changed, 219 insertions(+), 4 deletions(-)
---
base-commit: 6c17058df51333bde765894cdb421862187d8c9d
change-id: 20261208-b4-ath12k-of-freq-limit-cd05d51136dd

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>


