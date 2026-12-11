Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003129;
	b=JA0XKqtS0bKye1zMH2h35RbZcog1zPYmIteSLHK63MPZXCKI2WXJ+5gYv7aezmOc7uh2
	 m9OZ+AthEhmkyEFwhepDittMJIxVfrYKj2bQhdiMiGDB7xhRYMelbDJDCiHyuDohJSkUx
	 5Ir/cMlYD31AWknuuN/1E42DyFOwQHsTDt5TNrUNmNYGyxiLvRIjsAQIjJbngR0pTrSLb
	 pPW1HCatsrNoALbBHiz6H3QOI3VwtblW9liv76//aqFUoD8YYHH40ssVDqcH9PHqaKEfN
	 xGlcSkKwVDn8QyJ0WY9+WOGdjO7pw0qqinWnjniaqqGcgiFJMHGGmQ+nt1RI0azeBHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
	b=lPnphHOpQ7wAT3WXFsSaQdyFoubdyDaRaajueJk7ycsxYEm9/fbUysgYxzsROvGFdexU
	 hDQ8FrmTAq8gI3lsHI10c+2csfSo2e4fMX5JsLXGPlLVDHdRBoW8vwz9WC3OqmKvxUXgs
	 bDsKUYnTPJ4DNBFJ1yMB90ntYuzhn4CDFFJLZyn7fYhq1pQiI9eh/HsCLmWLiY1KGMfw9
	 je5TOUcjthyc3le6oVVj0wHBFTlx/ueeuI9wZ8ANDROCnywTxsI32+79uwyyv5rr4NewT
	 saww110o9Hw1SjVzoZyyiB2pUvQGo0kBN1Xn+PLhWAg0pS/d1ZrLJ4tHRNQpzDduzhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2dReoj1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TEEUFWeG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0D0606A33B
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF0D0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2dReoj1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TEEUFWeG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvWpu3775367
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:32:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=; b=g2dReoj1zxCfTtx+
	0Fx9LxaQTFo039+xHEBnbhCyNbbj2ALhsiE8yVSMH4Fj4LHLCKf5RbJ7YCo7Ji4k
	gfp39ZBe3srgkj23P9ryKb409xoF6g2h7lIDsFCFu9rjrZo7sjJyPn0aAwt/FDCN
	QKAN1ZN08//vPdWgxI6SNb3j6piZ0GGtHRN4hpynQ0VcKf/XqJKo9afXwV0nsFjQ
	0jPIF74vXvIUgZXFWhJJi7dEVCbOyLPzAHTAe6nNYfUc0vJirSuo0Hu2Af94r7FB
	ov4Tovx09+qN3KvDaJW5FC/bm7DSqbaPKCCzM54rnWJnmCaGVZLctKcQQ/q5u1Xw
	fsql+Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw3jc1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:32:07 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0329e57eeso10614285ad.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:32:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003126; cv=none;
        d=google.com; s=arc-20260327;
        b=W8UQKNar1GPn3C6n34WonDxVU5R+bl++2YPMgl+9FNIwhbd5M/zeqQVXVP2JXcKSUE
         KAg4ywEy98BmFlR3gQj0o75TB9eBesc+D1Mwd4mUXa8Rl4s30XMzu4DZKbpoNdlYWp74
         NFXp8bSzkS0wHC81a5mcCszWtY3VNTmvNEi5f3pcp0UoFAlHnuBtUQGJylodvfwq2jVL
         OKdL+xqh9KIJx8qJAZRPdGRNCvUkTEvmkRekEi5srTUWcPdMYlrCI12VgzTeMu5GdTt4
         W1fGwDc+esgiyuRKT+3pUsfB+fIOWKzZdCn3ZA6zluPJED3aongYiSpUScQdPjB64uWP
         YSsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        fh=+okDciIuVG3SFPedQD+SrGCphdFazvUKXNk0r0QASsA=;
        b=lUtk4ZX/MzoYupx4IFK5z/ySN+hHArADYaKfs+n6KL1blui/4M+ckcyHGwnkhG5K9R
         pdJjvOqeaNY7mosap5zKP5pQ7X+sV6cFiB3h3BNZ5HsTc3+c5gl7fceBcAqhwWbePiNZ
         mMv4U+iwUhH9zPzJWQP9tCd03EYb3jiryc9dsLqKKpDnWeEPl8O19jVcRPq3/SJmoWoo
         LnMR+lsLygiknUWxWyLktqsvL4DC9CxrXGih0rc5WCkllet1OM3ZMBnyVfhCgNQ+cqfz
         CvOz8xOvO5YpANODNPc/zRIVdKZqRoms1cfTHzWFnEl/MLNzK2SE691WE/MI2kNRsnk4
         8a0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003126; x=1797607926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        b=TEEUFWeGGmXIFN+ZqpaU9CflMl6gfB0xQhOp4ttILSGOIkWzyYqmeXhIbXvTklBlT9
         uaXRwZRv6W5JQFJGqHrAry50CwPcZd+kA08jbMfKx9oJXBTf9tqjjrvn0xLeIT0EeeSz
         78of5orAhTKGWypZNGZRuF6W+ZfpRHB0Mxoi035cyT/qjz+x1p4X28Qr2Lav7Yg3pn16
         50QKzAIKoYBe3duOZ4SOzBOsho9gMqSMjnKDE5MBxVIejT1wNuD8VWdyv4C06vnmeqNz
         A3xbuMazNLCvZKJBe6ohjvxIo//V44sJK1rxdyluS7ir7dLQKYpE0Q6FDCkdKzTPHSqC
         mJmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003126; x=1797607926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        b=OJ5vIyoPyyKbGNwiV2xXqFg+SmbhY+SSSXF6fyVCvx+G06xie9JzPW6XvzGOIJPW6M
         oF8p/tX3H5RgYXQto3LIm/f/HVOn7/VVQS8fyDuq1hqlIxGCoQrCrP1+xDVS3I+4+4AP
         yPFV54Rbe3rxlrWMs3FM0mOGU07T/Rls4rvSCJsPWFtYBF8Oz/vzt0mywLsCcvbGrTyf
         EvWvtXzcN0UTatpE4HW3lVi9tfitsm08LFMnTUACMCEbRyj8c3+1Fjfd3KqzPjf6vOCn
         T36P91zz4edEWz5dlrqWpkdxIS8naard5z66gjAYBLNlslgWTw/RsUO1wWKS5rIj9nfJ
         aQKQ==
X-Forwarded-Encrypted: i=1; AL+hErEFJ/sa2uu/46+2A/Dla25hsm//C0o1DcTBsHKxilC/RNigV/amShiXmZ34kTD2+zdnT8QbeQXwapia@vger.kernel.org
X-Gm-Message-State: AB4q+uElxRm0turRaCBGXr3JRPabTf98zoQ4Nnn3dgCAA5URfE0hr+zA
	/YklHmpImro3R69fV2LwfbVBg9JOFw7gv48wQU8MMJt559PooqTHiDPlG869+rqO62qMVz36/XN
	irXQnLvvOoGac6m33LCj1OA9yqe9tEw0XuApAvuBSv5TWpPgQbh4eZhNo9BLItwzNjCfia0Cc2u
	s7EKkKak8SqcF9ZqYjh/BccisAsKJSl0hhcNoXN/o=
X-Gm-Gg: AZFdTZdCU8b20/XbWyuGMbmej+nZNdednb1h7MuBoOTKfZ4OegREef0GiKoDrHA4g4v
	9ePFPPEpvzPevTzHsQ/u/k0dukGBkfpJHf4wV77+bmvdkwi1BhA8Nuf5l8KmL7sb5YBWBUYQ2qi
	i8MmYgS6ZgH5hWJWskvIy/VcvScT2CgKQQSL57+U6OrMw1FLCRA7wwbmPafKz45bzp3lJs
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id d9443c01a7336-2f47b59a41amr34560425ad.4.1797003126389;
        Fri, 11 Dec 2026 07:32:06 -0800 (PST)
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id
 d9443c01a7336-2f47b59a41amr34559995ad.4.1797003125842; Fri, 11 Dec 2026
 07:32:05 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
 <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com> <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
In-Reply-To: <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:31:54 +0100
X-Gm-Features: Aa3M54o0AHyDZKzV7xTB8re2JQy-tjE6ZCuWHLIgFxcrYzvUgzyQ99gUq9qfpQc
Message-ID: <CAPx+jO8U6-AcVDoHaWKQyXT0vNekLXWPNH3KHrkVJTxZfCRyvg@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-kernel-dev@aliel.fr, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX8VDbIy8ynuTg
 AosGw/lePtMUbc13d0ZUcoPdAY+XwYdQps24QqjRmW5MTLm12v+nmRwDDA/h7LvvQ/oABfJJGJS
 bISSXjGt0GcYDaeMKZPbYWYoJP2MhhqmezFVfJFDTDozBOQBMMkFGIPHIkiNoa/qomixAnd+2FF
 Q0gdWTvl673q700iZY2IsDvN53FWGjvJhtdGtyWOdCQtTTTjwP+OBFvwPK6a+X5zcYcYFPa6DxL
 2S/f+QfHeKUTh0HVJeqwyFN6Y7zB8Gh0HhmszSQgL18ig+hVJ2Xvr+VgTN8X6iHcNVSG7KNGqLi
 w3X8KIxac73J1Xiwfz7P6R9MIRVnkIwyV8WQGMPEctaWOH8mjYoTIggTozmkgOhSAjNXghqZhzI
 N5tC+I1QJzaRUtgeZayJhG7FpeU3iinfVELoExZW/cEoGXOIv9l3mWCPLqkN/CBbLBfZpGqkM2c
 TozkTtdVAKVVP4dOMtg==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c1777 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=KKAkSRfTAAAA:8 a=VwQbUJbxAAAA:8
 a=ez_H8jcoNtZoNmzgZRYA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: QZoUCBKsngjX0auuzveOFCwbE8Jcsl4S
X-Proofpoint-GUID: QZoUCBKsngjX0auuzveOFCwbE8Jcsl4S
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXwIymwP6fVFHE
 psPpAcOBEB7oAylyuRpmEfURaYf2pUDLw5SC9PuOLo77wv0OkcdtDveDoGLK0Q4x5LKw2mJvnN8
 ptBNgh9sBjMSyL5i+Dz7ItofT5m9jt0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Fri, Dec 11, 2026 at 4:05=E2=80=AFPM Neil Armstrong
<neil.armstrong@linaro.org> wrote:
>
> On 12/11/26 15:36, Ulf Hansson wrote:
> > On Tue, Dec 1, 2026 at 9:14=E2=80=AFPM Ronald Claveau via B4 Relay
> > <devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
> >>
> >> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
> >>
> >> When a power domain is found already powered on at probe time (typical=
ly
> >> the VPU domain left enabled by the bootloader), the driver registers t=
he
> >> genpd in the ON state with GENPD_FLAG_ALWAYS_ON and never calls
> >> meson_ee_pwrc_on(). As a result, the memory power-down bits of the dom=
ain
> >> are not touched.
> >>
> >> pwrc_ee_is_powered_off() only checks the top-level sleep bit, so a
> >> bootloader that enabled the VPU without waking every memory block
> >> leaves those memories powered down, and nothing in the genpd framework
> >> will wake them since pm_runtime_resume_and_get() is a no-op for an
> >> always-on domain.
> >>
> >> This is a preparatory change: a following patch drops the explicit
> >> HHI_MEM_PD_REG0 write from the meson_dw_hdmi driver, which relies on t=
he
> >> power domain to power the HDMITX memory.
> >>
> >> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> >
> > This looks like a standalone improvement for the pmdomain driver that
> > I could pick up for v7.5? Please let me know if you want me to queue
> > this.
>
> Yes please queue it, and add my:
> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks, done!
