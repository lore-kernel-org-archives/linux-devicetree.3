Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399140;
	b=e+dHfu0VQy3xSeXsVzqxwQpZ5Pgz0uY6MO5G5k8RGTdaxQdW27t+jFGfi1W3GyHLFva/
	 mmex2/QlU6FCXVts961tgcf/i+6cZ655lgcQdnOX+UXfYZ7vmdPygX6hDzcF1yX+AtmVV
	 /rU1V0CX69hGvVPJHkmQ/Bf66vn+OFejwDuV91WpAboJM5fEqWsTUkIAiFOp1fLVcBrZa
	 AV9zHIRQ6sqSawOd8M4iCG97XLPFao4g/B9Vl8oHcGV8c3W6ayXdcgS+GNDZe+XE6PY9Q
	 HUCCKXCraOvd6muBT0c0SFVzL0vamAfbKu9le0b5cE/r40jqLjMsJcuV30VQ3qedmzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5TX4DwPlIXFgS9ih+M4oFBmhe7rjJj0uDQRKF5GB1nU=;
	b=ZSYfbkLf+5gr2qWpxWNPdHZCRKD1LUZu5BHaHEtAsKXSwKWEUNDubWYSVI44AtPcr7aM
	 Wmg04CDNEFvdYeio7CzpDF7TliuG/Je8EZFJspaa0IH/2pYi3py0Gxsuloi371Zj2Yjbk
	 pSI6jusKJm9a68tS96YbTZORXrfna6W/zYQvlen2GVvEKCPhJCNJYVbtNRC+kyh5WT214
	 FcgwCac2pxACrK0sVSebpDrWZ32e4v4kS7p833PTk1a84jX1Q2VGKk1q/MrDps8n/XcvR
	 mPyK+GgCiikmlB3fZx+KqEtmpuH7m7x7Hh6CyCuPZuOYG8DGq12n29vt9LdJSKZPgxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmZRHcb2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD09606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmZRHcb2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2D9C1F00936;
	Wed, 16 Dec 2026 05:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399140;
	bh=5TX4DwPlIXFgS9ih+M4oFBmhe7rjJj0uDQRKF5GB1nU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NmZRHcb2Hjc+zSCOkl/F721P+f1JXMoFzbVEqewEglvXh87UkgYd9hH/hP/CUU8f2
	 mYeQq5JRKGckSjYjnGnogyMsgh+MMmDjdhxWcFcqafO8Ga2tCbKl54+dFgfho4z6SW
	 kGSeqj5olngUhfKFkFS+MpN/EbH+t8GyOYXzUhesEDDsWEG9/9geZm4nCLk8hqZCDk
	 z/GHLy62OMvI2dBqzwoFyYV6T8SGpszQ5MMQPjzcugf9e/ERBnOYJzCY0H83c5NqzB
	 GJxjZnnPSLU8Dvtwaf3BvV2XRLe18EFzGkWb05pnV49I+AOUl0Yj+y80gGyC8Ar6Jp
	 Fz6QQ4a/CB3CQ==
Message-ID: <sashiko-outbox-272165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v26 2/8] coresight: tmc: add create/clean functions for
 etr_buf_list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-2-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
 <20261216-enable-byte-cntr-for-ctcu-v26-2-56c63b2edb47@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 05:32:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] coresight: data race on drvdata->etr_mode with
  tmc_create_etr_buf_list()
--

commit 574394349effa8761ed3ab666a4a8417561eb860
Author: Jie Gan <jie.gan@oss.qualcomm.com>

coresight: tmc: add create/clean functions for etr_buf_list

This commit adds tmc_create_etr_buf_list() and tmc_clean_etr_buf_list() to
allocate and tear down a list of etr_buf_node buffers for TMC ETR, and
blocks sysfs buffer replacement and generic sysfs reads while the list is
active.

> diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hw=
tracing/coresight/coresight-tmc-etr.c
> index 361a433e6f0c5..c32cec14477d7 100644
> --- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
> +++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c

[ ... ]

> @@ -1918,6 +1920,205 @@ const struct coresight_ops tmc_etr_cs_ops =3D {

[ ... ]

> +int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes)
> +{

[ ... ]

> +	etr_mode =3D READ_ONCE(drvdata->etr_mode);
> +	if (etr_mode =3D=3D ETR_MODE_RESRV || etr_mode =3D=3D ETR_MODE_CATU)
> +		return -EINVAL;

[Severity: Low]
Can this READ_ONCE() on drvdata->etr_mode race with concurrent writes to
buf_mode_preferred?

buf_mode_preferred_store() and buf_mode_set_resrv() update drvdata->etr_mode
with plain assignments and no common lock.  tmc_create_etr_buf_list() also
calls tmc_alloc_etr_buf() unlocked, where drvdata->etr_mode is loaded twice
without READ_ONCE() (and buf_mode_preferred_show() uses a plain load too).

Concurrent writes to buf_mode_preferred trigger KCSAN data-race warnings and
allow inconsistent double loads in tmc_alloc_etr_buf().  Using WRITE_ONCE()
for drvdata->etr_mode updates and snapshotting it once with READ_ONCE() in
tmc_alloc_etr_buf() and buf_mode_preferred_show() would fix this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-enable-byt=
e-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com?part=3D2
