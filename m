Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895143;
	b=fzpa4Vsh4YsoDOQzEnCMa03bVDj+6qkSdvFQcacD8aI1a2zoIHafu/UhdjgQ1nOUbXuM
	 n0Uamd4St9Vl7S9mPIMFDOA6jtwECRjNdA+nvQWzjAFfJLIxTYUf6yBnaz7a/am/+/wDW
	 CwBNuvpCTTneGTi9EaY/i8RAt04D1lYgz4JhJPsazn+XnzssQLouDIlE/rZVcF22VT7JP
	 2KBpzAee8/qdBdTEljhG2/Aq+P5eCniI5bc3uOsHKu3R8vAkNGoZt471hnVGFDrdTBhNT
	 xBEtkhKEmQnKE5PSDG7fvmFnS25L4QlPYjDTSpSiyhGd7eo2MrgWAa+Z1xyNBuJtSlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895143;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bf/+m52YvP4CUlQ3xK0pyCiWRu7Wfc4z1pWWjB9P0jk=;
	b=paKLjjHq/JMtMj0aY+i3C8+kIZt082uN1b5SLcH23CZY9utssFFRU/i/HSJA84bJyMna
	 P6FG6jM2fYEmrA+0+GSKmtOpp4gbCy84F9k1J7MDpJRPu20GW4t317VswgKas3py+Kvcu
	 uYTShphFVo6zhX0X757lhidGzoKiLgWUw6MaeIF0agenQ58rMx7vZ+h0dEI+bN6KWh0/x
	 wnouYLCXZicJet8qwvBwtKxafrROJO8WNX0JXNE2vJzSviJuayAcXZWpNy9xCZ6NwgP3/
	 JzueHDiNQ+CGbdCnwnmgwLH7X+KeUP8+RwNpdsj6SoXhk8qcrTIRBLIFwT5b/Rfe3TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnG4jBgS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B45660A3831
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 09:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnG4jBgS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0D131F00A2E;
	Thu, 10 Dec 2026 09:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895143;
	bh=Bf/+m52YvP4CUlQ3xK0pyCiWRu7Wfc4z1pWWjB9P0jk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MnG4jBgSl8bCFtAy13n7eJP+vvvCFUAmXcRtWFkMn6evBNS8UfcRp3Y7AjWn3LgUk
	 hyFcEBalKIiqACDG+7D/htpcTEPkXAPd8jR1I/+mZue2Wxu/o8qdl8fsSKVNu1zixZ
	 9W0kOzvpwsVoRRrZZS+uNMXg6Qhj4X1+jG0ANOrFeIeXXscMlUHHw27WSgKbCm5aoV
	 qvvhyKWlDEp4le8UOjLr4Qn+N5hNGu2XmI4I6GnwOH91ko7zlfwXnlGnxMXPz5zLLp
	 nf3cEDyl4zaqJvWkc6KnM2fVJf8IAsLr6fnTMav2lnxhY/JZrVC/PSUxAs4yAhyV3Q
	 61N6b8BywCTXg==
Message-ID: <sashiko-outbox-260673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 6/8] qcom-tgu: Add support to configure next action
Reply-To: sashiko-reviews@lists.linux.dev
To: "Songwei Chai" <songwei.chai@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210092122.288828-7-songwei.chai@oss.qualcomm.com>
References: <20261210092122.288828-1-songwei.chai@oss.qualcomm.com>
 <20261210092122.288828-7-songwei.chai@oss.qualcomm.com>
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
Date: Thu, 10 Dec 2026 09:32:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] qcom-tgu: silent 64-to-32-bit truncation via kstrtoul() in
  tgu_dataset_store()
--

commit ce4fe061a18f43660cb544f648ded8a9c5726024
Author: Songwei Chai <songwei.chai@oss.qualcomm.com>

qcom-tgu: Add support to configure next action

This commit adds per-step condition_select sysfs attributes (reg0..reg3
and default) to configure the next action for each TGU step and programs
the corresponding registers on enable.

> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
> index 99bef7f94026d..373b7d8865a2a 100644
> --- a/drivers/hwtracing/qcom/tgu.c
> +++ b/drivers/hwtracing/qcom/tgu.c

[ ... ]

> @@ -121,6 +146,10 @@ static ssize_t tgu_dataset_store(struct device *dev,
>  		tgu_drvdata->condition_decode[index] =3D val;
>  		ret =3D size;
>  		break;
> +	case TGU_CONDITION_SELECT:
> +		tgu_drvdata->condition_select[index] =3D val;
> +		ret =3D size;
> +		break;
>  	default:
>  		ret =3D -EINVAL;
>  		break;

[Severity: Low]
Can this silently truncate 64-bit input values written through sysfs?

tgu_dataset_store() parses buf with kstrtoul() into unsigned long val,
while condition_select[] (and priority[] / condition_decode[]) stores
32-bit unsigned int values for writel().  On 64-bit kernels, values above
U32_MAX succeed and drop the upper 32 bits instead of returning -ERANGE.

Switching val to u32 and parsing with kstrtou32() would reject
out-of-range values.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210092122.2888=
28-1-songwei.chai@oss.qualcomm.com?part=3D6
