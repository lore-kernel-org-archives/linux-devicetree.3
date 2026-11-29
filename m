Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923232;
	b=p73IiXKNpUTl2Tdwtd+GK4oPb5kSHQj0StkoxIg6fBWri775AH1rpXJvbr3OA92/+9NX
	 OtMQpZgDvn0B3NVQbL4irpVdmvBv5hNvPsuzIkko2QkbECMZJ9KUSfmrHwS2TPX2F4lk9
	 XHAWIio4vGkdxSlVMXysQ7CBQgASQqPocK6i0ztS/GSYG3vLv5te9A1PXREAIesKf/3ro
	 NL2/E25kygCHItdQLAh6Iqn+7iRAqPPY9kC7N+GdjgwVabH/73Qdzq1YkxLjXmXrdnX83
	 HJOKtEtrZzYNIYchJmOm2ePg4foOIavdkCepI3ah+oZbgOlUjunTFfh2MAALk2ETdKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
	b=FQBThlTAw0lneFC8Z1IdjGxp83j1va7BYXInavJDre1B0Wx8PJJ2GYARmlLhz6h32ZNl
	 Ta8fCuVHV8/hMtMaQqTMzBvlLPblTWbyholCUkBfhygSn/lgW6VcTC0BfFyDSbwyJ26if
	 c8JgaPS61p6MInpXHGXK6SkAep1Z6iu4pee3OC96wV+Q6toYJjL8s+Nn57IJBrQAdiMXO
	 wN655+j0leFujBYBu1uTuqxRTGojO54N6Pg3fR4L6p+CmHlcUoGJUklk5DlM4LPLpL1xD
	 Ih4oj9CyNv2veLqZkL8ePLPxKUIxIARiYJqle14RUh+25mh2AO5A7/ZQWOinPIBDGmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvWwo0E8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I56rmfDT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9028A606A324
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:33:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9028A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvWwo0E8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I56rmfDT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT0FlLQ2687636
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=; b=BvWwo0E88hc4fWrd
	FffQ8OjK7PCoZiFcBEo2t/WfN5dt5J7NuWGTTpe1BF413W+EWbcMSlGCH3GN6ZA4
	OGca6N1s9/KvqAnjSmqdo0W8QYWemYjITsc6Xu2vmwpF+ZSPIeil/ug0R31AyooR
	wcSD4imQdLZ/1hDm7VkR+WEhXj8ZPrCnwpP2mn/uJNxfkPnBhOyBdK4szxolnTeT
	e5vLepoB4nmUUmsEpReJepZezjvIJwgItPoZDHc0icAa7nuvhqFsDrhY4+YuR8nd
	9TqI5IlQ8wIZz6O2euUF+XGti/GBKlBaa+ApeDTSt7EpryKY9pz0ZCgZ5yPc+Iap
	e0ZjuA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7nwste41-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:33:50 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4f7d6b98eso135546067b3.0
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 19:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795923230; x=1796528030; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
        b=I56rmfDTVfGLeVE6NSrJXxjEpvuEgNeLBVNLAp8wAa1FVZl9CgB2/uINc+H0uohA17
         BvIR3IrW3HOiBsB0ATvRYR9r0Wv0Vzzk3RKufgH3Dc5twSY9zSu9Rez4VkdXNE3UJBMx
         On0Wbbe03X26brK9PtI4bedOkqoBLrgjj8+js+jT0HHedg0t2OFEJN39GwUIX5U0vRAg
         os/p8A59Wdi67zRxfvmBlVSKpVEIV7WH5+bu8tKaWD4cEr8bNj33EWzOrae8XYMMMZ5y
         B95rdtSXdLeIX+RIYhQqDpVPNlTc4BuosFRcWdPQL8xwOXUyD2wdLFapAnuFu33ggjEv
         zbhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795923230; x=1796528030;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yp9c8fdN8NhrThI44MtmrXbc4aZdDMnV4CWoKcj8wHU=;
        b=ZwZpKiVtyN14CWnhXj2rEHo4ja0g5QfrGQq6W3xJIVwmHuKWeqmxtTOeRXeEMVyTbw
         aeDFyAsyzVhn07xb5cQy7/gU36eWVCO4zHzM7JxINhrGWiv0c3AvNWuxt1T68GTTqUqq
         WCYzMZZUavdw/cPt0afwspNftVHGhgZ1m9tLlF+4nCTrBAwxrf+q97b1bgjasS8NIFMb
         94ny1vztAhHyBs/0gThOWeL8NrzT3ckH8zh3EtFg2dpqTk1VkHCB/z2ECZtpLRpRbCRB
         53woJWkiw4jKBZXZtH7fAdM4+lBLXYnidVz6KRQkVF36Cpjyeq4BRAl755kJplM62LnE
         WYNw==
X-Forwarded-Encrypted: i=1; AL+hErEy7nP+56iUhAuIz8002wd2FixQ0aVE/w3MzfDyMmqd3/+lx7nNJEd/ur+Tnv1SwCjGV9TRll4WD5yv@vger.kernel.org
X-Gm-Message-State: APuU4Z/ALSAy4aRyP3+Kw3zVw3SclWF/aMryWQSblcRqEWbkYdPKNWhx
	8yP/CibCNjwhB8KCKNYDGaFTbl5kuJRrGJZgb+Z+HXXV+YyPAdJGbU+swHdSuaF7m3hcPUNCRtp
	uf5I+nGLe1W2PYsZCSBheJrOXygwdBQNIg0hgx9lgbUgY0Uq3kgVRQU3XGmLiv9dl
X-Gm-Gg: AZFdTZeowk979za/t7jDsd4Oi6iWMSskoyx7K21eHx801IZQWF+aySGTJnVeH7MEkKT
	njHbM4fMdwGEFXTZNO3d4ZGEl2qfnW4tllD4AEkDjeyMYKH8vR8XOH1koOfnMVzIL6JxjwPgzx7
	Hv6l1KgA/tU+UhKsVkLwkYk+DLr6EA1C52uH+G6cmI0k65c95MmDjFA29CkfYE8Ir4agkwcxiRY
	Nv2yGdEBgF+YOm3hmd7mEfwt7LYmjmdI0Ny2HKUZLcHaalIaVvTxcWXpbTrjHQ7G4ks1HfvTJTJ
	kUzd+CpdseTmaOQnqBx4R0EKXlhC3JCvgfW4xTVmJhAmy751QgUiu5VVJQmG8XRr/rGcF0qQAAd
	hgVWE3vWrvIofR9AqrvJB6W/JnjIIctGlBeNdkMRVIGWNgQqyhIxoCF8luRgie/LvCdDkB3r+BE
	9Hq+KmpsZVgg==
X-Received: by 2002:a05:690c:a40f:20b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b5635b5228mr48472457b3.9.1795923229690;
        Sat, 28 Nov 2026 19:33:49 -0800 (PST)
X-Received: by 2002:a05:690c:a40f:20b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b5635b5228mr48472337b3.9.1795923229226;
        Sat, 28 Nov 2026 19:33:49 -0800 (PST)
Received: from localhost ([120.244.9.31])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52033f617sm110791247b3.39.2026.11.28.19.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:33:48 -0800 (PST)
Date: Sat, 28 Nov 2026 22:33:44 -0500
Message-ID: <31bf13bfae6d7778f472303bfe101b32.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Cody Kang <codykang.hk@gmail.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, Yao Zi <me@ziyao.cc>,
        Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        Icenowy Zheng <uwu@icenowy.me>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Sarah Emery <sarah.emery@canonical.com>,
        Ze Huang <ze.huang@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Cody Kang <codykang@vsit.ai>,
        dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org,
        devicetree@vger.kernel.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 10/17] drm/spacemit: add Saturn DPU KMS pipeline
In-Reply-To: <20261121-k3-display-v3-10-ec419e8e96b8@gmail.com>
References: <20261121-k3-display-v3-0-ec419e8e96b8@gmail.com>
 <20261121-k3-display-v3-10-ec419e8e96b8@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfXzFBeLbUoI0n0
 YWEL4zKa8RYJTivqtrS5665ZI3cOZPqNMe4oT3Q8JmGP4WEF96T6rpIlKtJOObahGo6OTt6kbfH
 zTvPpF1VURJDxm5665HIRIgeNitfumtRXOvS/C8hOpAbarEIOTi//juBSTUYT8PYvmpW5/GNMzm
 htIvwrQiynRPNKpZ/pO7897h+bdHB18ehiWPVqMXSv9hOwQR9YkWHMGeP+hX4/vIx84t/xRdOB5
 QjEHOIdGZpjpdFgWdwGcoyAJbMSida/2zwgmWegPTz6gFujNBe5hvsTlTj9FGIZlNaO97HAmYyA
 vk/Z+tc2xSfDHdvVqLE6b+O1vxMdIPLFyiNHEbcsWwPONqrnQSYvbcdb7/np42ldOOH86LMcOqp
 atRq+a/wBFHNxdijOZjjHs7iva42wS8bH0Ird3A1U9Q8alqUyTq42fIDaSkQx00hY80YshOUczu
 9GiCOsQu/hZfJfqHqzQ==
X-Proofpoint-GUID: L2NTqWfMxT4yE4k37HN7nlcSwazLz2Jz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAxMyBTYWx0ZWRfX+cPEHw+w2kgK
 Ydg0pc5XuuP3AAiz0r537oh6m41YqtAUamStRA8Y0/jWpcMjNlekVVaTNVVIW3XOmpOvAC6bndi
 wvW+KCpgqYNdVL+KzgVsA+VPM/UJ8R0=
X-Proofpoint-ORIG-GUID: L2NTqWfMxT4yE4k37HN7nlcSwazLz2Jz
X-Authority-Analysis: v=2.4 cv=To1zFzXh c=1 sm=1 tr=0 ts=6b0b9d1e cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=r1R2P697X4eI0gH+iewh9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EeVw9TY5Ke_yehSuVZUA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290013

Hi Cody,

On Sat, 21 Nov 2026 15:40:49 +0800, Cody Kang via B4 Relay wrote:
[...]
> +static int spacemit_drm_master_bind(struct device *dev)
> +{
> +	struct spacemit_drm_private *priv = dev_get_drvdata(dev);
> +	struct spacemit_crtc *a_crtc;
> +	struct drm_device *drm;
> +	int ret;
> +
> +	ret = aperture_remove_all_conflicting_devices(spacemit_drm_drv.name);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to remove existing framebuffers\n");
> +
> +	/*
> +	 * Bind-scoped, not devm: the aggregate can rebind without this
> +	 * device being re-probed, and each bind must release its own
> +	 * drm_device.
> +	 */
> +	drm = drm_dev_alloc(&spacemit_drm_drv, dev);

drm_dev_alloc() is deprecated. Its kernel-doc in drivers/gpu/drm/drm_drv.c:
"This is the deprecated version of devm_drm_dev_alloc()".

> +	if (IS_ERR(drm))
> +		return PTR_ERR(drm);
> +	priv->ddev = drm;
> +	drm->dev_private = priv;

So is dev_private.

Guodong
