Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885162;
	b=XX/EnvEyU5GgvJ1QndYWTj5yKLJH2sVHbJNd2wObAYz85DXCr3SSCovby39+1q5gTRrZ
	 I7aiH1pslr1Q8ar0f7TljP12Eqssz4Z6rNdMgzNozCpWLZfby7GkocfByNnotJsJrxQjQ
	 AWL5KGtATUXvcyq9h5YJYEMnEsBrynHjPhIbGJX8uEZLZNAamSpARIv0fYQKLlLvBzME0
	 ibRikewOVb4DsNyijls79P0nR+cAAZMmgL0vM+ZkM53xPRjNJfyYNpZZ46kbyMgyhfaJZ
	 0MdqCadEm/6wTIJJguSCjfv89Ummy/u87szBn44VskyUbNNrMagygBfpgCoLCd1S9bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XC5m39ZZtbHamgOd3AfQn/kJBpBmuZavJ2Sq8K6EDQ0=;
	b=fFPuY/stVQXy16QZx0kdP0CF9kucsbOA9J+b1ow0z6u73kWb0dsxWoKBqW9qLUr+g23c
	 UGFOuirVxif2rT4WLBdF8+lzko24yRyK8bX5CiUOJm8PlR27DfzvHybI8iHTSw7bJDlXw
	 x1ctxMyvasSW9JwsbfrnYv0yLWO12N3hsXeX6UZj572qBOWH80pcpy1NituJY5OKi57kg
	 Y93QK4SRkHJO4XgdbhkRCZ0L5BIOBT9bO+4yZ9F7AADqpKV/m2BBJH1uiYzlbKADWwx1Z
	 U9/g7IyAmyoGZzAkIvWfCpcCVhZx0di/lqBwYjGd+EnOxkbx6njF/3PnwsIE1cpk0Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TU4JP93Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E3C6606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 20:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TU4JP93Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC3071F000D9;
	Mon, 21 Dec 2026 20:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885162;
	bh=XC5m39ZZtbHamgOd3AfQn/kJBpBmuZavJ2Sq8K6EDQ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TU4JP93ZkMpbp1JWDi7gnbJGaiguj+y4H/C2JJeBHiVF/ix5zxSJZMB8r5SenTnYP
	 SioyGP4oK7Ty8LCYVdGAkGVZ0wOvbHq32Gtc0UNVIG1XTzIM2M3dzbs9c4cg5gv4W5
	 fCyjPGBT4aq5QhIgpNFZh03FG3nr0rlDXi4Wn/t7rqqnuE678cZDHX3JOZum185IWU
	 VRWCdn02dwn9Nl62eRbk6L3/C8ZyRKIzJndTNKtcQAX5+9LQPXKridbEwP67ICkvGp
	 j4xNQ6moVxkhWqCTO7onOcy4kFVFHxNxZos23x/kHeuE5K6Og/hRfGmDu0LrdRfljf
	 348KdlKm8Fs4Q==
Message-ID: <sashiko-outbox-283263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/5] dt-bindings: arm: samsung: Add lucky7 board
 binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aiden Isik" <aidenisik@member.fsf.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-for-next-lucky7-v4-3-53db140646c2@member.fsf.org>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
 <20261221-for-next-lucky7-v4-3-53db140646c2@member.fsf.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:32:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: redundant word binding in commit subject
--

commit 50f3225919b408df3f3214ba00054152489901e6
Author: Aiden Isik <aidenisik@member.fsf.org>

dt-bindings: arm: samsung: Add lucky7 board binding

This commit adds the Device Tree binding for the Exynos5515-based
Samsung Galaxy Watch FE (SM-R861/SM-R866) board to samsung-boards.yaml.

> dt-bindings: arm: samsung: Add lucky7 board binding

[Severity: Low]
Can the redundant word "binding" be dropped from the subject?  The
dt-bindings: prefix already conveys that this adds a binding, so
"dt-bindings: arm: samsung: Add lucky7 board" matches the subsystem
convention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-for-next-l=
ucky7-v4-0-53db140646c2@member.fsf.org?part=3D3
