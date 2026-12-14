Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797285568;
	b=3RS2Op/ZzwYpYgBSRDcfp06Vfnc5JfdySlbNItnCKrfEMi3vXvP32WweQLGSPRmKmVk0
	 XuAdwyYWvuIvqrdJ0Iu4bgnYKbO0QUDM0Y8YAbsXYRhjaMEb50EcpVjEcZ/KJ0ss9LkNx
	 OgLfONAT8Ner/e9BfYTn3fi9JfiDDdD0luhtb1ZSea9kY01BthRJ58Bz4rwgeKw5TEbpp
	 DuaYOsCFATuKaw9tUwXsKNXVqDefbDIGjh7OHs7gblKIX2Dfp0Xbuo02s6sIAO9NvnOH8
	 69hQ/BcIgJkBQy3fUGpkHOwBQKqFLd3Et3Js3x+ef8/i/a3zC9eXVwf3uXSyz9/mroQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
	b=nmVpwWf81DMkKmch8ZDeDB89VIbmeHLQPH27rkLW0NmsPxJmmZ4GB8Lma89+xTA3eRTK
	 gO5i3HDdmm7aSiTm/Mp4RK8H+l6O235HEyz3u2iTmuIopKGKGZbjfL6iaBfo5ewOjoXkQ
	 /qYKuT/rQjy94s6/aTOh0mwKm6GbvT59baYTpfRRB9zk8H71FaM9ollMVAF54mCZ2ChmJ
	 R9mWvCrqontec+ljOkMXkSwZR6pJhS216WsQo2yRg0dnyGb0PvmwOrZTi0gmlga1LLUzd
	 /AfKVpRTrWs/PyN6IeDtr0e9sM1Gn/CtLOy/l0tH1IKFj799wDuywM9PSod6C988qjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDjL3TEF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C7A606A321
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 21:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0C7A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vDjL3TEF
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so2655981e87.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:59:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797285566; cv=none;
        d=google.com; s=arc-20260327;
        b=FCCe+w6dU+e52p/Lhhw6st1S2R5LomOw+TJ7jEGpja0BkRJHCNdaZMhQLP4pSk/unl
         +7EctcfjqV/JWh+gOVB8qFF1O0nR2ugrG2/YCcR3j7gKyytI4R8Bl7Qrvcjgk/6nJi0y
         X9AZzLIGqnjcnk1OP2IR/OO8ldwr1AsiWcWFH6CF0MjJiDqUX2K3nM2vxyX8xiGr7WdE
         zxjE0To9dwldtgsdQJOjMPUM26Blq9S1ELR/YoSF2ZC4AP0XY7aP6vmaQmX49QMZRWvt
         9G8WRedltXWdMNRuE2jk2Q+MkNrcjh2X2Dxi77FSJih6UbR5NOUnZwHg1u5q9AmPnvZV
         oBrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
        fh=Oiv7bW4uKsNHAxgok6hsXLGhX9ZuWwdXNBigxBTlFO4=;
        b=IbsFjklWDEu1MNBczDOHNLJuzKHmrBRsn4pubfN7OZB6sDYft+4IQpyN0BAuAnd8Q0
         VIKfexKq1+jE6e7M4pRxzyM0yQw5t9UUhU2d70prpWhN8eVUmIwfFHplG3VfBwE8VVuO
         jaFAMctWWAVamibS9d91kCWIIADaXrNQ/AGPFXxpX+MPKbAc08c7yE3H2D9ZfujBYBWE
         fN/qSKJkiAcFTsFCfHxV+ftviORkQHFKXP9F1GpL6WmZjOhi1fasZ/uvrEf9p15H92uE
         F0nO8PkMOz5lIng7V2AyVQIq7NglsPSWiIreHjnSBGPLHs2lJ59Haqy52kYyYXgyFHh9
         Is6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797285566; x=1797890366; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
        b=vDjL3TEFChvGBCXm+lPAsmVqnGGL2VGlSz2ugkANPD1Xqx64WfQuljSM6p50byqZhC
         Rt2g4RzSDMtKdYSx8wz3IxfNJupx+gWmAtCKoVsKYqD93O8CfqtHiYm+OceuFEebgYay
         JJeSdvFnGt4SC+yMh+s/t/LA+4w6CGX6ZXo3EZIhk+x/Eh/5nVL5tascnJ3OpAWiiw14
         KQx2rXc1m5gcJ48AxIz+GVvaQA+rJ4+gldB8tUsDuIXoGrp2uYgRPZNBLk5e7MVIkf6+
         Ks8tVh2mckswXI28I3dh8vhMSVwasqMnU3X774PkdFHuO5JeE4STcnuz3e2dG8f7bEi1
         1Ajg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797285566; x=1797890366;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+gJGG+3yozViVwf52Kn96eUcQ7fgFKCwb817BzuxXrk=;
        b=AEEo+cG1RQqHy8454J8JQ+J3ckxd5SVgNi4HnBSPnKa6v0QXu0M8kAzVQxKT+TcAf4
         IPuUA27i/rd0BGMsLZG6P6AVMB8AZXwhCw2JG+E2kFT6h1wYNRu533vzjRI+dJ5DmZYa
         z7kU5QDU8+zWTB4ubNFQ3cVxsnl73+F6/wV8Ya8UVfg9QgXa/2GW0JrYaWEO1BZu0Apx
         Dhndt1fntbSqFZrDzkYXKrl1rc9YB4ahta2TXlwpt0V7/wC+GIyEYuvGp/134mjQSzPM
         LMf2NyNrtc/XV2bUsXgus1HZMSDJa0qCC6k6GJxJFR/3EFYW+6XIhP2+gKOHjuLnlpc7
         j0ig==
X-Forwarded-Encrypted: i=1; AL+hErHC/aBVFFNPL+wyFm4Drop5ybZaMKEI+A2FfgkbKiRHLS5JC+9FMYzx/yIIwo97k+fhWeG/2N5D4IR1@vger.kernel.org
X-Gm-Message-State: AB4q+uHpjrRjVYFA80wERSRqFLOBbMUsSUBFTYjqPz2kFjxkNxuUe0if
	9mdac7yGx7A6nutPbf/zRD5jhE+oqYf++Ce2DmcDIkWA0cGHD/K+4M0v01/qWxkQm3uTOocCQ0Y
	tDHGXHNKPl/tjuL24/qNwNbPwVjl9Ukw=
X-Gm-Gg: AZFdTZdxNL+wT4Capyw67I35zgEtxb0U+s/a3bP4gg8apU5SDTKorMxBaMSn1g1raGt
	gI1G1ti+q2XrSMvibCvN/9LJdPhxw9IZeG0etqK01wCP7XrolCfftsYADnz2WPVQRYTnaTs136/
	jSuTbBzx7Izpjh9sU23rCcU8LKXrDZ3ra2/wX/6Kcc3uyYhiTYjOAq6A70bHTU2vK1zMdcULU3x
	M5REX/471EejF2lET+namWgTLg73nduWlWucKiz7Zh0gUJM7dUxsSh9smecdwkqYv0e8QV2oDwf
	EOeeC8GWxI+W/OqHJw9o6nCwtzM5XOFNPybfqEmoWuvbe3dfhUqGGNYwZagf/C9lFjzStz1ZjdB
	2Ky9NqeqIwbL/EBgNMAhfZh8e0dU8sIoNL23qcTZWqy5M2ItfmS0Sbp/p4GqJ0Oo0jKVA3l8H7Q
	ZWvFRVQSrFR4ugYmGHxKDXhHGiYM4yif3N1q40J7+Afnqko6HLNsWunPYKcD7KuVZcO4GSO8sai
	Q==
X-Received: by 2002:a05:6512:3a81:b0:5c3:9b44:e4ba with SMTP id
 2adb3069b0e04-5c5189d8cc9mr1813644e87.58.1797285566008; Mon, 14 Dec 2026
 13:59:26 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <H5Aw3PDfGdDJJyZe_iUkxsynBwtLIovXTQrGexk7jlzxstZXtCgEOEfMRotr7jf1Vs9MUDHfKjC3IrTeR0HOYg==@protonmail.internalid>
 <20261207-qcom-iris-sc8180x-v1-1-cea59ec42c95@gmail.com> <153c37e0-3793-4080-a39d-1bf7f7d2360d@kernel.org>
In-Reply-To: <153c37e0-3793-4080-a39d-1bf7f7d2360d@kernel.org>
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Mon, 14 Dec 2026 22:59:13 +0100
X-Gm-Features: Aa3M54qwr5q1e6q_xciAiIal1UVOcR-uwGBPJaRz6XOmBAXwI0kFldknMtQb3Gs
Message-ID: <CAPcTEm9csfCjEvjJQEc4utyOH9M9k2U3zKE7hfBDihCZ4iQBTA@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: media: qcom,sm8150-iris: document SM8150
 and SC8180X Iris VPU
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bryan,

Thanks. I'll list myself as maintainer of the binding in v2, and fix
the dma-coherent comparison in the commit message.

I should also have said this up front: v1 hasn't run on hardware yet,
so please treat it as an RFC. Sashiko also found a real bug in the
interrupt clear path. I'll test the series on my SQ2 and fix that
before sending v2.

Thanks,
Robert
