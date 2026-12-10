Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937005;
	b=dwpoqZFxVQ6eemruztSd43+JAxCbaCINoHtdcDjHVJkDeJXbKSUm4mZbA2cpnG96f7Lw
	 hBmfD6e5K237oRWyg1QU8EiseeU+BrbczbQL9nUWtMRgp+rcS8uqIZjzx5OTTGfasZOrJ
	 j8lRCA8EZjO9HFeGF+1D9gYyQyMNI8TtWsT6tER/1gJZ4imRx80tdG7i3Sw/pxC+9Aj7a
	 2LbNe+yPjJRIeM57HlCxCliBFXzvrvVCD389jdCMtwYitSAuUz1DZaEKmSEp+uODCaP0z
	 rIWoqj/F9HPz+42qo4ymLuiMtplO4JCwcmeEPTKuCBYa3DxlIPCoIYf1sJxeOIwyFMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937005;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=42Qza3uS5Hj87am45gQIO9khP1lAUftFYTLhij8ZzbM=;
	b=uViODGWViqiZRitnEOMZGG2sv2w3zDvsBbaDbotkat7SJqF1ORmbTOHTWupa8s81AWEv
	 jcHlT5XTO1I7XvrwRamArK3DsEySxjaZyI02lKHz/xiIto0j4ddxc/HhatXVo+YtrzjTD
	 5D21oiv4bsuJ+Qi4E6mZBb9384CzinLdbpdHISrlLsI7u9MeVHFbAI7OJgZfpCyc5vsJk
	 ZzIQcVwxVybWkVc7zs3BrZwZAC/zo3AN42XqgZg4osp3wsF2UjRM5Nb58I+/rCjZAP0nd
	 SRKpRK712QaHv70bGX1g4nMpqfS9a/YOG+HtbnPpbLLXfSpWKcO+h6bHHXWsQa4RAEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K+gY/lud";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 468D2606A33E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+gY/lud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFC3C1F00A10
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 21:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937004;
	bh=42Qza3uS5Hj87am45gQIO9khP1lAUftFYTLhij8ZzbM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K+gY/lud6QaKH20b0JDf2bT/tGKrnnggsuZoPLOm+Lm3sCKah2xG1cc++ahP4lrDv
	 wE1Lfcu1MhCBJz7wOMUBdfRYh+Zkpda7zCld/n2q41blp4tGSfFImqoO+C/Hdc6cpl
	 YEKTRa9ew8TxD93GzROI1XrxBxSJlTfZ98FGzeEfOhZS0XOUkD1awdMgknxINM+0aT
	 gC2kK5pLP2Ym7QgGb0ZW8fCdY5kpIfRvEfXXqafH5w3B1VRy7JZfy2XnRnaNAo57/+
	 EWFCyN9I1pr8MRk1GYO0Y7GhGJZqRrx3rxZdOKYQXwio1DgREz0Kyg8yRtng8czzUA
	 BJJVM7IEopq5g==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso170835e87.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 13:10:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEjVK+O8gJWF1ML9vphP2GucEH39bsEjcQM0eO6YS2fUWsNMNlgbacGQooW5zINdb4sTbekQVuCoGK+@vger.kernel.org
X-Gm-Message-State: AB4q+uFDGoJu3MxRW6zHJVQFoLkU1IX6hOC6iOhAsiTTjHxC7cYrkya4
	X1nEcKzkRKs7tUBf3XTFkehesUJU9aSI2DiTAx17xVuz4+4Me3lRCLhtQZ+m9o2Y5ueLNmI75zZ
	IniLT/b2Ugk8y3zXlP/mepQcByJg6Z9k=
X-Received: by 2002:a05:6512:b9a:b0:5bf:b144:fcbd with SMTP id
 2adb3069b0e04-5c505536404mr98691e87.42.1796937003496; Thu, 10 Dec 2026
 13:10:03 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124100746.3887616-1-john@phrozen.org>
In-Reply-To: <20261124100746.3887616-1-john@phrozen.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:09:48 +0100
X-Gmail-Original-Message-ID: <CAD++jLkRqhVg_QZLuuct9k=kUJJBQv9EA_7FhOBM9GbNdA4pPA@mail.gmail.com>
X-Gm-Features: Aa3M54qw9F0ouK1_T4rPeaES9Hk6mkJpV-1IKvvpFfXZpSGslo7sKRLY7W4y_Sw
Message-ID: <CAD++jLkRqhVg_QZLuuct9k=kUJJBQv9EA_7FhOBM9GbNdA4pPA@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: pinctrl: airoha: limit the conf pins to the
 largest pin group
To: John Crispin <john@phrozen.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lorenzo Bianconi <lorenzo@kernel.org>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	Christian Marangi <ansuelsmth@gmail.com>, lei.dong@airoha.com, Linqi.zhang@airoha.com, 
	Rajeev.kumar@airoha.com, upstream@airoha.com, Weifeng.xu@airoha.com, 
	zhengping.zhang@airoha.com, linux-kernel@vger.kernel.org, 
	Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 11:07=E2=80=AFAM John Crispin <john@phrozen.org> wr=
ote:

> A conf node holds the pins of one peripheral. The bindings allow as
> many pins as the SoC has, so a node can name pins that do not belong
> to its peripheral.
>
> Use the size of the largest pin group of each SoC as the limit: the 17
> pins of pnand on the AN7563, AN7583 and EN7581, and the 8 pins of
> pcm_spi on the EN7523.
>
> Suggested-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: John Crispin <john@phrozen.org>

Patch applied!

Yours,
Linus Walleij
