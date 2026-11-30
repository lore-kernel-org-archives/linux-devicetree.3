Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036234;
	b=24MDN2w+B6Zgiue0elmd45wOMMGIX0Pg4vGxXMhweXuVKLN4LcF6ChL5ro2gGS3+wAXV
	 0E9EI9TRHd7U0NfN6NQg4NvMLO/rWEFqjYPTDsCE8ipsoCh6Kwwwk+iW7pfweRtBHA8nO
	 vdriUQw0xblkaUNLgG/w/5F+WijEG49SxW9MAgxOa7W02aek1G3RHd1DUM/BawkHEMQbK
	 3xFc08zhlblhXnuC6zmKYdX7WxcwsI+NSQDLPYHHoj1M1+EgmA/m6EynMR7Ipnzt+ymN1
	 rCrSwPS8LCF7LYCvwnjUMKWOP9HXMOZDUb0edfE3NYpXF/cCvn1PaZbBiGz+LnkKM+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036234;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IStd9/KGO9uX8Medx9/VSz4ajvzvxMwvV7yCLaS9AIQ=;
	b=lt4Qk3DMI8+HCtUW0efxS67u5VNZLQlDS+w+E66iUwtRYky1vsnFWy0G5/R6F6ii7Juy
	 nXsUnXOoCtJLEHSoO5almeW/j9cy6dL4+OU5dEicoGxfedRGw6yx6O5cWJV0WH6soxTTv
	 vyNw4REA/yI5ehPCu57mH/ciNR8YaHvp35EnlIACj9oHllcQO5zaJC+4v3T25u1XtvrFL
	 rVe7BtItLC685xztBtj92IfoXgcorMWZ80EzF/FabHqXHtYc0Z7Y/52/uPS5KLn3Ye+GW
	 zGxR6pdpkfQg9ZmuAiA6wUVgzrjCiay39z0tcZBTIcX3A5lAAWTXeiwafS77dc1Ehmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCZfLjuR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CAA606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCZfLjuR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57CEE1F00924;
	Mon, 30 Nov 2026 10:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036233;
	bh=IStd9/KGO9uX8Medx9/VSz4ajvzvxMwvV7yCLaS9AIQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aCZfLjuRyFUHNl2MGzqiRWaloOOPTj6ixuIcY0RGXMA5xg/mNNDB9Gwewz7FSq7hP
	 e8YSn7oZfw7o/5X9RybLmV+p0h3R5QMXCQ6oyqYu5zP8hkxixUSowdkzaABJ78sUh2
	 NdzO4TleQX+WV9dBF76TJa6utHEhdpitbqZUERd/omsRSjVKfgKG7oRZiwGywc8D2z
	 Zv57By/o4+e2VVJBTQLz9yRJhxo504Exr+dT8s4ZkdlwGcqqVF+lSC0GhyHnF2423l
	 zcBsuUGox3P1kMSwmVJafvUp3IVgQCkznPwpNz3CXYw8W1/bZvZgzPsxjXwLZoWdI2
	 dKGEo17GweHUQ==
Message-ID: <sashiko-outbox-240900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/10] media: qcom: cam-icc: add the SA8775P data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atanas Filipov" <atanas.filipov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261130104955.1288089-8-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <20261130104955.1288089-8-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 10:57:12 +0000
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
- [Low] media: qcom: cam-icc: unrelated erl to err_logger rename across
  core and SoC files
--

commit f4d786832e73f2a427034fc060c5f26066c2f34c
Author: Atanas Filipov <atanas.filipov@oss.qualcomm.com>

media: qcom: cam-icc: add the SA8775P data

This commit adds camera NoC interconnect support for the SA8775P SoC and
renames the error logger member in struct qcom_cam_icc_data from erl to
err_logger across the core and existing SoC drivers.

> diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h b/dr=
ivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
> index 9cb665d31d95a..c79749fe8daaa 100644
> --- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
> +++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
> @@ -90,7 +90,7 @@ struct qcom_cam_icc_data {
>  	const struct qcom_cam_icc_sbm *sbm;
>  	const struct qcom_cam_icc_irq_err *irq_errs;
>  	size_t num_irq_errs;
> -	const struct qcom_cam_icc_erl *erl;
> +	const struct qcom_cam_icc_erl *err_logger;
>  };

[Severity: Low]
This isn't a bug, but this patch also renames erl to err_logger in
qcom-cam-icc-core.c and qcom-cam-icc-core.h, as well as sc7280_erl and
sm8250_erl in qcom-cam-icc-sc7280.c and qcom-cam-icc-sm8250.c.  Should
this rename be folded into the earlier patches in the series that
introduce those files (commits "media: qcom: cam-icc: add the Titan
camera NoC driver", "media: qcom: cam-icc: add the SM8250 data", and
"media: qcom: cam-icc: add the SC7280 data") or split into a separate
patch?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130104955.1288=
089-1-atanas.filipov@oss.qualcomm.com?part=3D7
