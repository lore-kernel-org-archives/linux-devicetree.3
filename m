Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994518;
	b=042zxH2bWBufVKoqr5zHTgvJDjuDn7HmaKkK66smjs+5sV8MuWQVw0UvPAos7lJHmYqY
	 U254gUo8fLyEKHNDnnjQAf7ZpXYtKboHIdhfv2eEnXP6VoERGgA0mjKLwwy+cw6MHF/HF
	 0OkrxIvOFDPxBIh8rC/yTxbP2iz//VKF9Vj/SrjzypinsRtJpcQGm21mA7cjhy8fuzChk
	 kKCb5J0GPbmI39VIOXpATJYYqV9x0IYdbp/Gu4q6Ny5CbVRQsyy0TdEz/DCis4wmUGVHz
	 7qsRVady7Pyfl3id4gfgd/1qUYxHwsmNrMyOXdIJzpJFe7/CjoplyQivstBlZ5Zelzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994518;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O+4El239IsJv9Sstfb1jBiBJ95s/FRc26qaOlf8TOpk=;
	b=PbJ64VPYvhlZ9zKy5DpQ7q24u+w0NBwcipVdg+eUkq+X1VRcWGL/o3OFMknGsI//DFcA
	 Q4/jw4IV3mue6FovYvRwjVP7H+v0kxFHrYthXAW7PIEr7LV/D1kb7BbcYC+ZfYCN36vfz
	 gXDRnEDE2MxNxZkpHViV2evgvM4FplYd3Sn+ikIyjrPvbR6naTR1FgAVPhD49cl9g/k8L
	 72nvk0ANX1JebNsQhJRslXZPLM8WctmSS8GxDN4PFdYdMBp9Do14jz6AokiRDp382kreJ
	 ouUeuIG7IFiT9woVJfK3psYA8dnMlHHK8dR+Oh2ZyQsSqHetKGO7aB9s5icWmUXW6gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrUlcB3t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3618606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 23:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mrUlcB3t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E667E1F00898
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 23:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795994517;
	bh=O+4El239IsJv9Sstfb1jBiBJ95s/FRc26qaOlf8TOpk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mrUlcB3t24t2to4WpLCYb0htCJ/q9rllr2hF9aW/7aB1LhP2ENad2tAWYG5UmJG+9
	 TVTo/SxOsHT2nC0RABuXWnO0NLdiGdRqvK2gEm2DASTUDpYtkJnzT38RMVSu95IYDY
	 IG+4J5iUNCBqNeQCjgQtwKhl/PUM+fsK2fT7sSOb72D/krrw6TM+IGvjCKx9QUxwbq
	 wzxxtPMfPWkbdQkZH8/G+zGpbDrjptFZOpT4Eb9e9usvP6hEfCpppt9GGbUNFmpw+C
	 1quzxnpt08R+hTuwfCBskVzrT88cWLvmjJO4WZRLsRtX9FAiI3TdyPIHRPIhrd3Fn1
	 OPxRgjMurBlqQ==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c1a3374400so7942648e87.2
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 15:21:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGrTdbOsIYVgcsqachQOrGCWvRO/MqdWpYAO/5TvK2aR0AvpuiQwb8TZbmwQDjqMDVXjaIimUHvQEPv@vger.kernel.org
X-Gm-Message-State: APuU4Z/QzYmLiJM4tS7NXLwfwKeSsvIGc+BXNOFjNaHiLe/0lhRrf8C+
	RqRySyvtnSVORZlOaEknP5uC2pV+OjTgu2Sdurf+ecG9Cp+6i/qP3KwTffLeA5QbIo8/cfv/cOB
	Anetw9T0XAfwriBcqxu8ftKjGPi2Fq3c=
X-Received: by 2002:ac2:4c54:0:b0:5c1:4e18:39ca with SMTP id
 2adb3069b0e04-5c1bc7cf9a4mr8893066e87.21.1795994516748; Sun, 29 Nov 2026
 15:21:56 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-mt8163-pinctrl-v1-0-2cfd12206b17@protonmail.ch>
In-Reply-To: <20261117-mt8163-pinctrl-v1-0-2cfd12206b17@protonmail.ch>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 00:21:42 +0100
X-Gmail-Original-Message-ID: <CAD++jL=zMrxi9GKPxvxOKjOgEO=bMLn6qUdABXnG5jNowiu56A@mail.gmail.com>
X-Gm-Features: Aa3M54rKipmwODXkG2eqJnb7PR3sgsBeen-4viaBsOyOw8DDeasb-NJh03P_c5s
Message-ID: <CAD++jL=zMrxi9GKPxvxOKjOgEO=bMLn6qUdABXnG5jNowiu56A@mail.gmail.com>
Subject: Re: [PATCH 0/2] pinctrl: mediatek: Add MT8163 support
To: bengris32@protonmail.ch
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 10:12=E2=80=AFPM Ben Grisdale via B4 Relay
<devnull+bengris32.protonmail.ch@kernel.org> wrote:

> This series adds device tree bindings and a pinctrl driver for the
> MediaTek MT8163 SoC.
>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

No review for almost two weeks, and while I know people
are overloaded this needs time to sift in -next so patches
are applied because LGTM.

If people are unhappy the patches can be backed
out, and incremental fixes can be done in-tree.

Yours,
Linus Walleij
