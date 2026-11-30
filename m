Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053840;
	b=JvvfhWfkQApfqYErLaZP6M9oXpygCjU//yZtXWKbzxS0NgwoIrKEt/dJSHXx82M83JI5
	 0NOdsaGXtkGzx1UVezbKGwqCG/ckRqDdYaRfMVWSceepJTj6k90hMfv8ghomEkKPaFS0f
	 eZwPmdLLI2+Bqm8mN7CJbjgyF4asgDX3B+TNoTNLALRajl7rd0L09OFTz8SWOTJn7i8mY
	 70htOafgc/BNe3f4vEsLM/lnJoCkVi5v7EZX/w7CBPt4IQtBS4ncXmnpFKuZn75sYZ3/R
	 sqh+3UiC+4nskIW16xrD7pz856MuAGeHamdig+6h2uOd5f/DaTyq4Nq6MBbKarT9mRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=;
	b=pu09XFl/8LDIigffl4PCk1oAOVIr02uUkZu78wi17Cx69ZvwkwXmy3r2ASvSX3uE+V4j
	 Q+DeXel0oxFF9fHoNc1Tt0X/wqrFwNv4XwW0lYzFXzjSzrWgom5bppeIqpuYRyL7RmMRI
	 VuH3S6vAIwXj41gePo1/ikTyIsfFd9qIJe8DxH6yPmDUsvhOQIfNptAo3RPR0ZpuL3eFC
	 Xs7eTojEHFgomsFF2UGiHxvVA8tZv4Mi5RjjeLWuVD8Nk71aW4JVt/mOGbydYSOvgtlM8
	 3218poLBlSvrB2y6J0kTcyflvvXt3bOeDX7x3OMoGMeqTUoCI9gYT3IH0osocCsZF/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGYgImXa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OT5oC0+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48997606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48997606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGYgImXa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OT5oC0+b
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFju4I2556645
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:50:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=; b=YGYgImXaYE9OQ6X0
	wmaTXnsP2Jl1twBxgHZJiLD5B0J8BwRE6rkjhHpwfk7397JWl4FJlHlC0vPFB4dA
	kqZCpCNxTTqqCYSIo/ywlZNUbhML0VtBB9/F0dfGGokeZ1S8K0fiBdUxmNXlDXye
	YdFnksskrX9511KggnvJfmmju3q4ecmTyvUYxxJzb8Y+KcEHdi8cmya7PhfW8r//
	VeyJpvQItvU931AQb7pFTqynscgboMXLmAKighEYcb0Ac3PvoR4oA0KGzJtOnWTU
	pZ1HGFJpYRs9VLnaq2XSXaIP1TjImNjYirKqEuQjcFUXbqE8PXLfXg2Fv+Br+zRh
	0eNbZw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wft032-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:50:38 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso7927930a91.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:50:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053838; cv=none;
        d=google.com; s=arc-20260327;
        b=LbuJ6OWtx5IwJUdaGzRxNNIP/MdwuSNEw78z80OgL2A5PpdqYJ3mkkAi4NfcRwKzpC
         VwhE9Oyddfq+5M8lnR/U3D90cmt1SaMvhUiCoy8iEogB0uTYbk1gCjh7dxS16stsgqor
         4DII5VjN+PVR/cL/gM/rsZu3OPcgyhmrwFvFTACucXbvQ8yShJvfmFVw/6mMjSA2C3H3
         mkVzAqGmV1jp+h9ww3s4BFFDfiUz+7ERL32IF2mPIAKdUe8wwQx507qeDmvMYGjrGglx
         Z+Cc2jBKA7lzttSJDC03Bh2f2AoTpLxQwB18OhkMa3ZtuBiSzL3aR6BVcA7KoccigBKa
         /50g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=;
        fh=2FG3N8Qj2oFfB4tbqMb3dppeTg3UjNV7niMn6bRCoQg=;
        b=QvrhALCW2oIk1AFYpcHaZxOJ3QO2IPh50W1N4/Jy1Srb1UQ6r/8wHXJVh8Nsx3USob
         MooMGrnu1F+wMr7xa2289wFNN7wUyn6ZOq6hwcG+oqy/RPY46FcGnh00xaUE/fhpWi9v
         fmQF4oe7bIcyPsGzrA6E554yP9JAcHh1wdP3rIwzOxS0KDSEaRIM5jVp9Dw3BNQfNW4t
         8/QX6FNSPi5J+egk8mj67+Vyl1R/7awPT1zUwg60vdDRbKoHPuuM8HJh/d9PKxMI6KiD
         v/BeoVLGUUadElqnj2XijFQeyZMkA/oKdyhvB1QSTNVgSEWf3ej7anYxEQVtXb1RB2lT
         nmnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796053838; x=1796658638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=;
        b=OT5oC0+bAsyFjAk3KPkCXChO9dQtbn9/VJj+qL/Lq/IsLMfRuqLIj40DwvTU6jmHOZ
         wqHTfRy6aSLR8CMK6aRHfcQZyXB2mLTHUWem7QGsEZL1PQ8ljhDdrOttKwTjiFnEtr3g
         AYmvb6E0bQvQvczYcxGiJiLeih+rqE44kS4KN3694gOAuGpFDbjMVndqlpRRpkXj96Oc
         WKt7D3rLJoLBM1gAnImST4ooHgI8HO777QpWQuRvuj2eM0xZIuHFTZIpLPtUR7/8XF1l
         qy0EqLZhvw41+A0ivRSwa63JtRERmJu65QU9WL9PP4Mu48gLqkquZbFW4rjSic1LIcpc
         iQVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053838; x=1796658638;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/0usujd1L8twvC3tSGPaDb9G5UiB+ym6Em1x6Hm75I=;
        b=maAwi+de7p3A1gc2YUFi+PbXOmsxRk9x7JTJHHzViZWXhlRE4L0yabdOap5B5tcA9L
         uzKKHltoPyv/CjwdA2BVHKHZxY/SED1s3CcJ8Cc5ANyh1V0VVWOJ0rk1E3CNK4NydaHp
         p8TtcS4maaomGbCCpakRMst02G04+R6QWT7yf9YcrpcUJH5RCat4cVb6zp8+0t9YOSey
         1rXDfIXqco9JQzBJbrTHBFySPuRPpeCnGN1JEi9BNhgiyqbaUDAeJqWPTrliwwife5lz
         wiWTAb7PeZvcqQ68+6gQt5T5lSzYjCNlQGQcX8a8ZZNYSl9zrTX2BsT+zp0XhLaxihS6
         lkVQ==
X-Forwarded-Encrypted: i=1; AL+hErE1L61w+90/0+CeHMunXfXg4PjzteM9XgLF+4Q1JzDfiL59n0fvMRg1HmXQtjK+B99TtyDl1D8wAuBQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+7wCFhICMIbYpN0/TjckdJKdPrZbfHoxgeucjAZ5uziVlajdGH
	/3+trFSVTInxzjKC/1+uQMv29lg19HE5y601Px+6eHAfAkx/dUTp4XcFnoZIqu99gcUvCN4NlmO
	++UOt8a2yny+sXgRIrbhYCupxM4Us0k3CXaEFg8IWxW+eojyVJDvDsgdLpDzjqROkklmJW4bcYx
	styH9BJldgKW/cfauM/yAKY+zb2inUhvjCise4gAo=
X-Gm-Gg: AZFdTZcsbQwYhLpTKRTKP9A8cwamcqRK9M2W6laBP3o+HAWrLI6WB8WXhUx0bOYkP/+
	OuO6tFYExB9kKc1wNJ/q+ugwdajYUzflAoDuZiDMsRH8W5LlHtHOYyvM8no7e/NwI0I7W8QWEYv
	UBHah2Xko/Z0kQ61kPMQdJsc5mFGsuk1SrhlYSelSCVroS86Bk6wqh0kEpGA==
X-Received: by 2002:a17:90b:5543:b0:3ac:6fcf:81a2 with SMTP id 98e67ed59e1d1-3b41cb33a0dmr30929219a91.57.1796053837535;
        Mon, 30 Nov 2026 07:50:37 -0800 (PST)
X-Received: by 2002:a17:90b:5543:b0:3ac:6fcf:81a2 with SMTP id
 98e67ed59e1d1-3b41cb33a0dmr30929184a91.57.1796053836940; Mon, 30 Nov 2026
 07:50:36 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119175002.458988-1-arthur@aheymans.xyz> <20261119175002.458988-10-arthur@aheymans.xyz>
In-Reply-To: <20261119175002.458988-10-arthur@aheymans.xyz>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:50:25 +0100
X-Gm-Features: Aa3M54qWNSZYmejbC4qosuWxYpfnZPHcyDoECcnczN4llW_5i7IJLVAU-5Umd24
Message-ID: <CAPx+jO9JCOSEMpzz6KXzoSB2AHSNVZytw=ZmrPdVEWw2KUkjag@mail.gmail.com>
Subject: Re: [PATCH wireless-next 09/10] wifi: cw1200: add XR819 SDIO support
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org,
        Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfXwR5Zc5nComnR
 +7dDpWno/X40RrWS1RmJzWvPhYXdTKhB6LckP1wgfW1wb4tzTXXCKL2gm7g3NR4q06tJcvmy8OF
 SiwRd5Q/ig16j5w3I9NkPu2a8cCLrkk=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d9b4e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=uilk29dTAAAA:8 a=6h8Mv9ZG8mqaBXYGpqsA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=tNe2SI_PI4W87SiTwJ7E:22
X-Proofpoint-ORIG-GUID: iJ8f7yoGmzeL4sr0D5xGmmRdFOhm4X5O
X-Proofpoint-GUID: iJ8f7yoGmzeL4sr0D5xGmmRdFOhm4X5O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfXxKk4Npu8tfx1
 6UlEjeITQPqx3HSIjGtEi/l58pPdu6eRn1FtfilBT/XuVTl8lSQdneHF9LSPqRUOML9oZs7AlY/
 rfi9G6+KpP0Fyh/qbzCnLKdFpGLWwQGPDSZfhWUfM+/GkkvPXFQ+Ef+cqfN+czdRF3UOzk2eYn5
 QN1pazL5kExbW2ABvUxx/ulwWvSJlAcc8bu1BiBHsDwxud3l3uAe/phG5tBpqZKXpp2HJ6cULKJ
 UdD+f087Ql8+iMin1X997OpuZPzcln786Pt/43ZWKfdEyMr6olR5DWXMuP5vcNKuviF29t0QhTn
 aEvuCtUL3lvuQlaeCKWi0P0yKe1Y+rBNuy9MRrTt2QaSsNTawk1jPFOMIqWql5vHs76lA8QSINP
 HPRHWPAnO5pCM/YXwzfdAfGxpcV8nYsVW501eQYebT1Mic/Vq5fISkU6SaZloGcpRoc2mkukfpl
 WcLeWmifKesI+RdzH7w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300062

On Thu, Nov 19, 2026 at 6:50=E2=80=AFPM Arthur Heymans <arthur@aheymans.xyz=
> wrote:
>
> Match SDIO ID 0020:2281 and use the XR819 download path. Reset the
> card on probe: disabling the function leaves the host interface in
> queue mode, and a second firmware download fails without the reset.
>
> Use the board MAC address and GPIO interrupt when provided. Otherwise
> use the SDIO interrupt.
>
> Prepared with OpenAI Codex.
>
> Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>

[...]

>  /* Probe Function to be called by SDIO stack when device is discovered *=
/
>  static int cw1200_sdio_probe(struct sdio_func *func,
>                              const struct sdio_device_id *id)
>  {
>         struct hwbus_priv *self;
> +       int irq;
>         int status;
>
>         pr_info("cw1200_wlan_sdio: Probe called\n");
> @@ -324,30 +359,75 @@ static int cw1200_sdio_probe(struct sdio_func *func=
,
>
>         func->card->quirks |=3D MMC_QUIRK_LENIENT_FN0;
>
> -       self->pdata =3D global_plat_data; /* FIXME */
> +       self->pdata_storage =3D *global_plat_data;
> +       self->pdata =3D &self->pdata_storage;
> +       self->is_xr819 =3D id->device =3D=3D SDIO_DEVICE_ID_STE_XR819;

Please fix the global_plat_data first, in a separate patch preceding
$subject patch.

> +       if (self->is_xr819) {
> +               func->card->quirks |=3D MMC_QUIRK_BROKEN_BYTE_MODE_512;
> +               self->pdata_storage.ref_clk =3D 24000;
> +               self->pdata_storage.have_5ghz =3D false;
> +               self->pdata_storage.sdd_file =3D "xr819/sdd_xr819.bin";
> +
> +               if (of_property_present(func->dev.of_node, "interrupts") =
||
> +                   of_property_present(func->dev.of_node, "interrupts-ex=
tended")) {
> +                       irq =3D of_irq_get(func->dev.of_node, 0);
> +                       if (irq <=3D 0) {
> +                               status =3D dev_err_probe(&func->dev, irq =
?: -EINVAL,
> +                                                      "cannot map GPIO i=
nterrupt\n");
> +                               goto free_self;
> +                       }
> +                       self->pdata_storage.irq =3D irq;
> +               }
> +
> +               status =3D of_get_mac_address(func->dev.of_node, self->ma=
caddr);
> +               if (status =3D=3D -EPROBE_DEFER)
> +                       goto free_self;
> +               if (!status)
> +                       self->pdata_storage.macaddr =3D self->macaddr;
> +       }
>         self->func =3D func;
> +       if (self->is_xr819) {
> +               /* Disabling the function leaves the HIF in queue mode. R=
eset
> +                * the single-function XR819 before starting another down=
load.
> +                */
> +               sdio_claim_host(func);
> +               status =3D mmc_hw_reset(func->card);
> +               sdio_release_host(func);
> +               if (status)
> +                       goto free_self;
> +       }
>         sdio_set_drvdata(func, self);
>         sdio_claim_host(func);
> -       sdio_enable_func(func);
> +       status =3D sdio_enable_func(func);

This deserves a separate patch preceding $subject patch.

>         sdio_release_host(func);
> +       if (status)
> +               goto clear_drvdata;
>
> -       status =3D cw1200_sdio_irq_subscribe(self);
> -
> -       status =3D cw1200_core_probe(&cw1200_sdio_hwbus_ops,
> -                                  self, &func->dev, &self->core,
> -                                  self->pdata->ref_clk,
> -                                  self->pdata->macaddr,
> -                                  self->pdata->sdd_file,
> -                                  self->pdata->have_5ghz);
> -       if (status) {
> -               cw1200_sdio_irq_unsubscribe(self);
> +       if (self->is_xr819) {
>                 sdio_claim_host(func);
> -               sdio_disable_func(func);
> +               status =3D sdio_set_block_size(func, SDIO_BLOCK_SIZE);
>                 sdio_release_host(func);
> -               sdio_set_drvdata(func, NULL);
> -               kfree(self);
> +               if (status)
> +                       goto disable_func;
>         }
>
> +       status =3D cw1200_sdio_irq_subscribe(self);
> +       if (status)
> +               goto disable_func;
> +
> +       status =3D cw1200_sdio_core_probe(self, func);
> +       if (!status)
> +               return 0;
> +
> +       cw1200_sdio_irq_unsubscribe(self);
> +disable_func:
> +       sdio_claim_host(func);
> +       sdio_disable_func(func);
> +       sdio_release_host(func);
> +clear_drvdata:
> +       sdio_set_drvdata(func, NULL);
> +free_self:
> +       kfree(self);
>         return status;
>  }
>
> @@ -408,11 +488,12 @@ static struct sdio_driver sdio_driver =3D {
>         .id_table       =3D cw1200_sdio_ids,
>         .probe          =3D cw1200_sdio_probe,
>         .remove         =3D cw1200_sdio_disconnect,
> -#ifdef CONFIG_PM
>         .drv =3D {
> +#ifdef CONFIG_PM
>                 .pm =3D &cw1200_pm_ops,
> -       }
>  #endif
> +               .of_match_table =3D cw1200_sdio_of_match,
> +       },
>  };
>
>  /* Init Module function -> Called by insmod */
> diff --git a/include/linux/mmc/sdio_ids.h b/include/linux/mmc/sdio_ids.h
> index dfffda3d8002..35789be747a5 100644
> --- a/include/linux/mmc/sdio_ids.h
> +++ b/include/linux/mmc/sdio_ids.h
> @@ -27,6 +27,7 @@
>
>  #define SDIO_VENDOR_ID_STE                     0x0020
>  #define SDIO_DEVICE_ID_STE_CW1200              0x2280
> +#define SDIO_DEVICE_ID_STE_XR819               0x2281
>
>  #define SDIO_VENDOR_ID_INTEL                   0x0089
>  #define SDIO_DEVICE_ID_INTEL_IWMC3200WIMAX     0x1402
> --
> 2.56.0
>

Other than the minor things above this looks good to me!

Kind regards
Uffe
