Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104363;
	b=IhtZ/gbabWXI0J2QC3GoHILgU2MhFkoYLSlaY0az4jfQCh+AoXdn+O8sqWj2epoDwOvH
	 9PDgA0CtMk5bTPRBOH5LFbLk2B5o9YxDfnll1Bu9cVafBPZI1uL6hjnMovhq8wnq1XUYN
	 xFWOPqXzCKJVKOM3qFH8WTIO8kk67Jtoh2f3F3j5O0wYFrAKQtGdcYRdATtqRFgG5VnJT
	 PCuJzr538kxRPtYFPjeoIb/B3sBUw9awUIcHI3CxAPhUEDLjtp7HRxvOFMhyU0qq+YK8g
	 HVkEAD81xKcrzAheotF4H0Odfv3z3cBUm8++naoVHIu5XcI6CM/jnZiWSVGlemvZZag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=v6pmjQaTyvJE6msJ53CSXKH6k5W3/66kzI80jIeOiTs=;
	b=EGy0Z1KeQzZNHM41GGER0GOw1/iBuMTo3YFhOMnmJrH4GvVeWN9Qd4TFD85yDS80wVc9
	 7gwTlvl0x7sF0mPQnSxPeQ8R905Nzt5w0EFT07XFxOBDyZgsO7Fq/Z5AnuWl6JiXMlYX1
	 Xpe4JYZfMy5k+LsRb+JpdwFgOxEOYK5Km4uBxiP1aGhSab4ZwUnAEwqQ8TIenMSTCi9ms
	 09ArHpauoYTduYcgZxnrGxxSfhva0L/qY2XkstLk6hwne3Hs58D2PxlJ9Hjzj/F2OJ05r
	 4ifL+0wX/ITAEddbVy2XbiFwQdmUljHGSRkUAy40znEkRAF8o2kFDWX0C9O50M/TfIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkqS2jJH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A29606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 05:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkqS2jJH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE6471F00897;
	Tue,  1 Dec 2026 05:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796104362;
	bh=v6pmjQaTyvJE6msJ53CSXKH6k5W3/66kzI80jIeOiTs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DkqS2jJH13banPGW4tAVxBMHuBZ/DB3fO4sqcLm7rRdb9Ov2EJ+k5jBkB9A503xgi
	 t3NBPVeFACLWdw2A2PIhVdMpeiBuR7rMIdv7OuZbrQ4qVK40EXONJnh/aCRKCu1fwr
	 gCVM6toqCXZWoKTIHKXCXhfJVh/E79lY/8LR0Pnpxn77eeBOqoUaN8wrbhDp8T5PIu
	 olvpJbmqLfVaVxE4klY/BUxBixGidxbeT7WAb2BK0pqIxwDQbWVQfjjasV9/O888oo
	 D6PaJjFElCApfJAp6VMMFOqcT54kXiExofnECkwjwfpdpXCj9K+fI5Vqpc5K1VlJhN
	 rY07NYn+IiXdQ==
Message-ID: <sashiko-outbox-242642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 1/2] dt-bindings: bridge: Add Lontium
 LT9611C(EX/UXD) MIPI DSI to HDMI driver
Reply-To: sashiko-reviews@lists.linux.dev
To: mohit.dsor@oss.qualcomm.com
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-lt9611c-v7-v20-1-fbe0e5581b4f@oss.qualcomm.com>
References: <20261201-lt9611c-v7-v20-0-fbe0e5581b4f@oss.qualcomm.com>
 <20261201-lt9611c-v7-v20-1-fbe0e5581b4f@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 05:52:42 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: bridge: commit subject inaccurately states it adds
  a driver
--

commit 9f4b0267a00ae08ae9a20dbc6682121a445c4baa
Author: Sunyun Yang <syyang@lontium.com>

dt-bindings: bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver

This commit adds the lontium,lt9611c, lontium,lt9611ex, and
lontium,lt9611uxd compatible strings to the LT9611 device tree binding
schema and disallows port@1 on the single-port LT9611C variant.

> dt-bindings: bridge: Add Lontium LT9611C(EX/UXD) MIPI DSI to HDMI driver

[Severity: Low]
This isn't a bug, but the subject says this patch adds a driver when it
only updates the device tree binding schema to document new LT9611
hardware variants (and commits for this file normally use the
"dt-bindings: display: bridge:" prefix).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-lt9611c-v7=
-v20-0-fbe0e5581b4f@oss.qualcomm.com?part=3D1
