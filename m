Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983354;
	b=nO8folPK+nlTkxgUScWUV0tJvU8R+RQWoly6PbANZuP+DtJOOtz+rz4SgAxJY02oXsw5
	 Hl7ARzHeQBd7LD0n1D6V8bY5xOZUqd4jHVfoF58JUnYcDkEXkuz31A4LBOFAKbaXkgmkz
	 FDTkVFFT2EN3SmITBbAewUK6fg3vCL7SCIUH7aNiPRRg/207bDzrZB5ySgaOnEVj1l0Ec
	 /ux22YbohoTxgXXRl29Az95ZWDgqAVAqmHmsRH6d4MPBnem6EUkNrz5/ODln3vDnNaG0E
	 /+JLOTgaY0P+/dxqMKp29HXIfihOjr1b7kbx3fluTlTQPzzhdigg3T9+KAqvC+0ASBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jHAZ82ndpMleuhhILP9oWjSrSvMT2+uEpFdz1wpuc70=;
	b=vfAcEIK28+btxbruGnR84tWJ0qYOK6FMaoBUdYD+RbPvZmqSlj8YUhp14k3aTQaDtLCA
	 y4xDACyfiZYHD/zejZ3OTVteOTaXeS4MqYG5rWxDV5tKg0Kz5/KiRCQKxpP/Mf5UPfBPe
	 4C5quWC/vsSrBQWUxDPXE0ys159qTIGFWQ2xbph6//C0YPsDROVIjimjlnWYjCvVTvx/B
	 pc4+m/th3ZRTQqAKQlU1x3fFSmkOSFAoN7n/MfJhmqkVRhJWkFh1IJtTzcWyIl5fXmT4C
	 5JqY/EFjqkBvD3XqBvbi8QbCyngF13J7zIYRZ01XQXNtkcpJNTeudcJ/jNfC4QC5+VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VvcRl/FK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35671606A31A;
	Tue, 22 Dec 2026 23:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvcRl/FK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BCDA1F000D9;
	Tue, 22 Dec 2026 23:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983353;
	bh=jHAZ82ndpMleuhhILP9oWjSrSvMT2+uEpFdz1wpuc70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VvcRl/FKEZ+dEdMjcYngWHP0BXf0IaldDt/pDsb6Q7wCPqvXwDofWZWTWErlJ06rk
	 FgAH1ZYhgDk2rdhiRqkmdmxW1/+b4aCJcVAXPLqWNvIdtVaYrRFlPJTjUXLXa+dFlY
	 rjL2jm1MDdMgKQM9jeAcHtV0HrPTHvM+cKqqiZBsBAjlIYFhpmdbd6juOYK0yANB6R
	 p9BS6nTP7CHy6B4ZAKD3o3rNBOVZhtNEkacgmNW1jBrtDYDDuWaxO7QWg9yg4fq2nr
	 fOZCZDbHg1SaiMnaLmTk5nmGxDoHMWAYAqkkz9X21ZxowklKHqpRtNYY9doIUPKYBs
	 hhJssAb/da9TA==
Message-ID: <sashiko-outbox-285149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] ARM: dts: qcom: msm8974-hammerhead: Keep the
 Wi-Fi card powered in suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Peterson" <emcp@enser.io>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-b4-hammerhead-imu-mount-matrix-v3-4-46aa9bf73c9d@enser.io>
References: <20261222-b4-hammerhead-imu-mount-matrix-v3-0-46aa9bf73c9d@enser.io>
 <20261222-b4-hammerhead-imu-mount-matrix-v3-4-46aa9bf73c9d@enser.io>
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
Date: Tue, 22 Dec 2026 23:49:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ARM: dts: qcom: missing Fixes trailer for hammerhead Wi-Fi node
--

commit 7e846494d68b76714c735f04abd94e43cdbd614e
Author: Erik Peterson <emcp@enser.io>

> ARM: dts: qcom: msm8974-hammerhead: Keep the Wi-Fi card powered in suspend
>
> Wi-Fi does not survive system suspend. brcmfmac asks the MMC host to keep
> the card powered, but the host does not advertise that it can, so the
> card loses power and every access after resume fails until a reboot:
>
>   brcmfmac: brcmf_ops_sdio_suspend: Failed to set pm_flags 1
>   brcmfmac: brcmf_sdio_bus_sleep: error while changing bus sleep state -1=
10
>
> Add keep-power-in-suspend.
>
> Signed-off-by: Erik Peterson <emcp@enser.io>

[Severity: Low]
This looks like a bug fix for the hammerhead Wi-Fi SDHCI node originally
added without keep-power-in-suspend.  Should this include:

  Fixes: ec4c6c57af57 ("ARM: dts: qcom: msm8974-hammerhead: add WiFi suppor=
t")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-hammerh=
ead-imu-mount-matrix-v3-0-46aa9bf73c9d@enser.io?part=3D4
