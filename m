Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640400;
	b=knaAxLLfCMxSJDzKUCnayEDd3UTx44eIGrQ932JcyA8JUoDFLhuyVnKWFKmPUECeieVb
	 No+Fa7LfuGnxH6eKJu2XDhGV+4ekf7bmU1F+rhKE4MiFmYIFUuN+yzM7V9RKeuYtMRsHB
	 k+6EB6lKZiGcw9Bghk5Emdo/oGx2tMkTb6cgAbpgPrUwZ4fG93JanQ+5IsQ5+8YEmmFoB
	 hwjDBpbeZ9fFLwRZESW8nzg9uZCflUsI9wKRrjd40hC2Z8OPf8LDqmOkCCClocDK7y+0t
	 1CBGlntTCeSnk1RNCzraBDpMW0NoI5WIDiO+PyYv0UHGN6I1Due9Gnu+Sj6eIbVYzVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NeeBhY8yEPD0lUId0eSYHmFRARRhTFV+C41OnR308qU=;
	b=Jaa3w3t9WWxgE9J1Gv97OJOBD7CfTAKcZu0TG8MrCo1yiY/MuvstbVUOofoyImYRKrSy
	 m4F5diP0WZx5EW3YGnwIAgRzlr5K9RKMbi55NXaId8vFpOT7mKLubrLTDVeGLOOlmsmc2
	 RsBayUKS2vOB9gma6iDXJyQbBoRhW3QoMbuUgnuz8SygZEkOMH9jYKjDvk1kjA11+PeVR
	 9g4CU5Z8+aMoJAW8x/dpEpefeIxt4TzcWDtvV0wIaUMhG4s4UFlon8vy00/one/EXqaPo
	 lqJVkSIUGfoEOnzvvztkxb/pjZ905miJrWQyRDydh8JMRw00OBDcRuLSLBl0YDrjb1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3Jgq2Rt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98550606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:46:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3Jgq2Rt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09E141F00936;
	Mon,  7 Dec 2026 10:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640400;
	bh=NeeBhY8yEPD0lUId0eSYHmFRARRhTFV+C41OnR308qU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H3Jgq2Rt2ESqC7sCBJRpACPcswdDQHT8COo5xo+/SHO5tVcwKuJQa8h6EyIkxWz+r
	 Yst7/BKDi0SpUO9wC/3C84Wu/WqpPo5tChByQp43Yu2s/WoN4CxYuVEKXn7SCe4vFs
	 M+iouP2L5TsIbMqcAyJemi7Mpc6W1vrOr+FOCzaYsGKv+ySuD5yf/+S7+LbHIi2KmM
	 QQuBhiidYRK1aUkpxPyy9ia81Toipdif6cCcUUMAeC/c1q66esyBszewh1LaeQlZnz
	 K2m8Gmhf5x1kFw3Yhn/rYSMpRtKVVeZHiYg350Gd7kihO2sZ61Didw3wkp7dcd/Q5v
	 GB/ymljeDkdtg==
Message-ID: <sashiko-outbox-253820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] remoteproc: qcom: support named secondary GLink
 edge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anvesh Jain P" <anvesh.p@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
References: <20261207-glink_support_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com>
 <20261207-glink_support_secondary_channel-v1-2-81c225fc3dc4@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:46:39 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] remoteproc: qcom: qcom_pas_probe() mutates private
  subdev.unprepare field
- [Low] remoteproc: qcom: commit message omits qcom_q6v5_pas edge wiring
--

commit 85afababb05ef9a567a6da91992d739141047f7f
Author: Anvesh Jain P <anvesh.p@oss.qualcomm.com>

> remoteproc: qcom: support named secondary GLink edge
>
> Add a helper that registers a GLink subdevice from a named child node,
> while keeping the existing glink-edge lookup unchanged. This allows a
> remoteproc to register an additional GLink edge alongside the default and
> have both edges follow the normal subdevice lifecycle, including cleanup
> on probe failure and removal.
>
> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>

[Severity: Low]
Could the commit message also describe the qcom_q6v5_pas changes?  It
currently only mentions adding the named GLink helper, omitting the
"glink-edge-secondary" lookup in qcom_pas_probe(), the duplicate SSR
notification suppression, and why PAS remoteprocs need a second edge.

[ ... ]

> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom=
_q6v5_pas.c
> index a0807615b0e7f..1b11341d69b4b 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c

[ ... ]

> @@ -1279,6 +1280,12 @@ static int qcom_pas_probe(struct platform_device *=
pdev)
>  		goto detach_proxy_pds;
> =20
>  	qcom_add_glink_subdev(rproc, &pas->glink_subdev, desc->ssr_name);
> +	qcom_add_glink_subdev_named(rproc, &pas->glink_subdev_secondary,
> +				    desc->ssr_name, "glink-edge-secondary");
> +	/* Both edges share the same subsystem SSR notification. */
> +	if (pas->glink_subdev.subdev.unprepare)
> +		pas->glink_subdev_secondary.subdev.unprepare =3D NULL;

[Severity: Low]
Can the SSR notification opt-out be handled inside qcom_common.c instead
of reading and clearing subdev.unprepare in qcom_pas_probe()?  Mutating
callbacks after registration couples qcom_q6v5_pas to qcom_rproc_glink
internals and still duplicates desc->ssr_name for the secondary edge.

Allowing a NULL ssr_name to skip kstrdup_const() and leave
subdev.unprepare unset would avoid both.

Also, __qcom_add_glink_subdev() has the exact same signature as
qcom_add_glink_subdev_named(), so qcom_add_glink_subdev() could call
qcom_add_glink_subdev_named() directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-glink_supp=
ort_secondary_channel-v1-0-81c225fc3dc4@oss.qualcomm.com?part=3D2
