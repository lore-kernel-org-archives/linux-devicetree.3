Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798385392;
	b=Yi9TD44Yj6jQ5YQKI7LRm8B1VowrV2rXX5BL+i7plh5lRfr7Apex9gdF9UEwcn9J6YhR
	 Ye7PCeAIoaPMUnUwSxWf4JpM5d8fajYzVMpyaQbZ7hdSCRIpJmAPpqgsXsbUlqW/9uHhD
	 VxvzUBMgquqYrgYOOE6V5S/ZdioBG8YbpLCCJw/xZIxWBlE5QhIMhvJxAPiO/a8pMKgEa
	 nzpMGU8vHH85HuI3z0dOeps4nBShvOTFkWEnjcdJ3DCPB8VX2wHB1cGnKohDw4rk1yGwX
	 adZd4twWjg2RP05JwXUdQtNVFzDjd5Yk+BHcw4ndTctBkAQgTAb22E1GixPdwlbRTcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385392;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vvTmyJBU2pixP14HOIVdJXYGDx3crkX+efpi3OyqVmw=;
	b=VI+ZrZuwpG8QEj5NF6fC4fFLhJftGIy9hOJBG2b3xQCZeAw7PmML7MY4EwNo6sckW3s7
	 C3p//y9URBWsfv+p4qQ0krmOYSB/R5JHmEhrClyKS+lpL3/kD35ONxX4XdFYB0w+K2Jh4
	 Jga8wBeKzt2Hwr2Na6NqpeiUlh6SuZvIQxewZhlNG3tAtxHmi2QX+R50FojMm/TKGTs1J
	 RAcOlsJB5olF2K6nVmcI1Ff6kcKpvCHfr94NYNnvK6Nf1Pi7inENIfuZVN2ObhJ82pA8P
	 3oOJl0Q2g0qZAMxz3iq4MUFATDnYh7RmPE62KbmmwrlZmG53oiDAqbvqVmZ+kk1qh0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zb6QRQIo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3686B606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 15:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zb6QRQIo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798385391;
	b=2LDR265o9eTS4o/3+jw0xbl4edFHGr9klMKDSMqQVyY7DH605psxR8INsE2zCNpEs9xD
	 U1GsYqDeYflOsz0cppHusyet949ADx8wPPkPp9616JOf3RnDEjK/ZqSehcEyl66pZcYw0
	 hw7lSzbT4URYU1XfVEP3JXvoVVxPqDgyYVtjm9a+5jZikucOz08cQSCSKAh0935k9ZgmC
	 bxjjzts0rTHSqJkZP+M66GMl0ZGVaQxR5cZX8u2SWGbOoChHEqspyFm5hk/2ARQQqzCbX
	 N54ANIVUNJS5pJF4mdruqfePcp5rAgWpXmytMvA1sGSO1xerkhJjEDxY6ug0xSQEGxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798385391;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vvTmyJBU2pixP14HOIVdJXYGDx3crkX+efpi3OyqVmw=;
	b=u0Wjpe4An6Qq8Hay8XFSkPcrE5T+G1JjVBmiXMQ4SJe08faA8tAqp5c3LCiX+WNa0zjG
	 HW+fxCKs7u38J0JEThJpe9JhwC4YFldfoF9PRf+DTk2Zen4rvPqmwfjUrrwHRS00Zdlg7
	 nTf5Pcg8ryWaa5rDckDH2SBTVXmKTkMkkffpEXsfof0n32cNa/Q2IR6fB3IpPpjzbs50k
	 Fn1KElbGposgoEENe3ZmMbPstWp5lmD8edlxm//HhyAZeL85pPxWg9FGFTpZ0FJM3vvW5
	 JNv3g/OSpQW2d9VH6rKH63YIroJUhZch7DaNsPesqatqtu+TGAZHrsarFHOLb0QT6qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D4B51F000DA;
	Sun, 27 Dec 2026 15:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798385391;
	bh=vvTmyJBU2pixP14HOIVdJXYGDx3crkX+efpi3OyqVmw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Zb6QRQIoLUFv/NlVjQDi2iVkqFU/xngujB6u1qFQ5Vjhbi8BpTA2z+9rvSABxrST2
	 vvIKjz0nqIefwHKppy/fEbb5rO0zl3DY/uamEtmJUuXgVb3D84tIlBCQ54w4lsEtwj
	 SqPHOeP0j/HDF9KJVdpRym+0RqKZiIirVIge2tPQAXlm2QEj+mIP51BLVSgphQrsZs
	 pD0NRrUYKig7+sJVIvObRNg9gu582RL1UXYeJ2oBEJstPILVKKdBSbQrPr+A0Wc3ch
	 Di9u1FQVE/nKiz4kKiU/qjpgc16HA76H/IZnWovVspemJsGe/OgJrAO0mlisBAfiRx
	 0ElRJTMXYuFCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8EC2D58105;
	Sun, 27 Dec 2026 15:29:50 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Subject: [PATCH 0/2] drm/rockchip: vop2 endpoint ids and NanoPi R3S HDMI
Date: Sun, 27 Dec 2026 15:29:50 +0000
Message-Id: <20261227-bradfitz-vop2-endpoint-interface-id-v1-0-e8f250e11f17@danga.com>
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
X-B4-Tracking: v=1; b=H4sIAO4uMWsC/yWNywrCMBBFf6XM2oFmsKb4K+Iij4mOiyQksYil/
 95UF3dx4HLOCpWLcIXrsELhRaqk2EGdBnBPEx+M4jsDjXRRRBptMT5I++KSMiFHn5PEhn1cgnH
 HH0c1nz3ZWU9aQzflwkE+v8rt/uf6ti927VDDtu0fm9mShwAAAA==
X-Change-ID: 20261227-bradfitz-vop2-endpoint-interface-id-0184d2b87577
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Shawn Lin <shawn.lin@rock-chips.com>, Brad Fitzpatrick <brad@danga.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798385390; l=1265;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=bUbgwuxJj1C9n/2N+OwGJXgWq5oiIA6yEbng5FGv0cY=;
 b=yANmMjeTtujm1bfdZp2bqkN6OpgmO1+OwmFjOFMwkWDUncOKMGx64v3oTPgv0DxBAC9R342tl
 L6FX4sntfPJBZqIplNz5BBrwmMuO7psSxtj51i1b+dJ1NkOc7UGEu2B
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with
 auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
Reply-To: brad@danga.com

Two related pieces from bringing up HDMI on a NanoPi R3S (RK3566),
whose board dts ships the port disabled with no endpoints.

Patch 1 makes the vop2 binding require the output interface id on
video port endpoints, so an accidentally miswritten zero reg fails
dtbs_check at build time. (Which is what bit me while trying to write
an overlay until I wrote patch 2 in the series, leading to mysterious
port mux timeouts that look like a VOP2 timing bug.)

Patch 2 wires the R3S's HDMI output. My little SBC's HDMI video and
audio work on my TV now, both running current Linux master (after the
7.5 merge window opened, and on 6.18 with the in-tree dts)

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
Brad Fitzpatrick (2):
      dt-bindings: display: vop2: require the output interface id in port endpoints
      arm64: dts: rockchip: enable HDMI on rk3566-nanopi-r3s

 .../bindings/display/rockchip/rockchip-vop2.yaml   | 18 +++++++++
 arch/arm64/boot/dts/rockchip/rk3566-nanopi-r3s.dts | 44 ++++++++++++++++++++++
 2 files changed, 62 insertions(+)
---
base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
change-id: 20261227-bradfitz-vop2-endpoint-interface-id-0184d2b87577

Best regards,
--  
Brad Fitzpatrick <brad@danga.com>


