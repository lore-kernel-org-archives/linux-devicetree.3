Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951103;
	b=C7mJMRyyMAybnpSwyx+Mp5Jnw7brNhsv0gb1hc5JJATcJFZrSqi197+hIXjposn6ohCn
	 uG/GvLQZa/T1p0ritqC7pmGGibL2FpVlq5iN4+eXXbd/IuZtL2Fi2HuigQmrTjCS3qQ9e
	 hCDs5tfj94w+JUMN9sfE4WEgLYREwmD/KzVd+sMvjKrV+3Mcx4idcfPGTxok3DJRBygmh
	 n1M+VvZZR1cl3m/BPXsTpzSMoSgIIAEVv3ZxD4VQKN5j6KBU8rHERoYbG35irQFBjMmGi
	 y8zlDETGxeUTk0wh+VCeKMpZfM6vnqbEjwoIokyKAEUYAy4PN9+fBHa5zO8JlwqR4Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951103;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4f54Tg8M8EdTUknAnL/K6VLg5WoczKywe1E4rtUG5Vw=;
	b=myK2npRuBZojEZqXXARDqt8tzddcM2MLbu/3x/FmQ4lLcESuB3OvzvwIF2JPuXU4unUV
	 Od7jBS9FXArb1I3akEvUcDKSPoyxtCuXTCg43QF0FVkjPtcdJtvWXr6SZrdSOiJFhkAMU
	 F4ec9b7wfZ/dgNsge/XFAoK2f54SaXeF2K7Ul0oHQfiXNfzPdJ0KugT25jwbc9TWh9A+k
	 M4NwVPZ6hVVE+XY0+QCBiQofHI7fwplG/2ieO8c4wigzD8UrvYVvCLZwLxfQv3OdSFVNv
	 FNeSlXvtx2K9XuJb+PUxnAB3MQn4GlnC36QdS1lkVfHf8fSGfh8AH0HwrOEYsVrHbOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iV/PtiNt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FHLMyEzU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E09E4606A337
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:51:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E09E4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iV/PtiNt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FHLMyEzU
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELVEb1773818
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:51:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4f54Tg8M8EdTUknAnL/K6VLg
	5WoczKywe1E4rtUG5Vw=; b=iV/PtiNtNghCQao7Fc8Mqql2BCLqh7O+ZUdAnV88
	WPMccy/Qixw+/kNqEhg6Pqkqjyo4vQkjCpwyUyo7iHJpnZCK4jZivK3BnKOCHnW6
	CqLLmEMQH/p2Di0KdzTQG2ptIgCtZx3oMQMZq9gdN4WZHaSAdsb9zR/aeqGQvToD
	OV8usGCf7eihLEPKAmJJHWNJ9Y+mn3QLwpxR1R0WtDkZKtAj6wg6ydkv8uiLQc3o
	S5Tg0hzIRRQV7ru7WAdK1NIifxFgLk9+wyXRzH8cQW4Xmak/kp+VpnMQWSjqmXBb
	384jPOBxA+i4MUXQplnzGYNfYUlqICg8pMa8AjbIoArdLQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqr52n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:51:42 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9525571f5ccso200462585a.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:51:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951101; x=1798555901; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4f54Tg8M8EdTUknAnL/K6VLg5WoczKywe1E4rtUG5Vw=;
        b=FHLMyEzUrTYEuC8Pj+Pc8cC4EO7285M+hMXievziHsvA41MX1+SrG1xSQo0ndp7+Pa
         lTzXG0X0LrF5hg64nzGiiZuaaRZxwNme8QvuuabUmFPqCdIya4ITa3TmnWevSr96540W
         kiypdtz+tc/5AHwoSzIj32N4T0dK0S3Tp9z5HRLW5xPfvJL7B8wlVN6JbK8f/AH/U/Kj
         cruHsO+51Z0r+/B0BM8v3VWaivQky20kJfXQGSa0PD0R2l6HJbAmrrTqBXtSY0vvL47I
         iKXhG1GWSStvcUyfvHmodhAEbTq5/DH2MPN8PypeyjexAdcL7CcAqGSNnBvpuL43GYMP
         iIfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951101; x=1798555901;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4f54Tg8M8EdTUknAnL/K6VLg5WoczKywe1E4rtUG5Vw=;
        b=mqmGYkryjyyQqYaKF4fZNTl/BckZh2kpYxk9YdR8c0fUL5XlDS7bOXwM5fcVnc00A7
         MNpc2kLv/zRh5IGNfHaYfagNW32VXz8TX+NTvu4rbvKCaYdev6Q2FEACjoWZ77RvxTNE
         MDeDvV6oWNVmiMfWNcKx3bw7lAKwqpzB+/3OCqGs+ZkisJ/NL8m4+JRry+lN76aOjTnD
         kctgL26dQX8n7sEx6vg+dBnTLt/CEzUSrnyguXbC1gszC4B2OEIc+AsZvVSfB72+r688
         j9xogzDiVWm76gIkAl2/kwxiebtcb3hg8Z0z2EMZiXbL/R851jUW09/MTG/eX+3Du8df
         tkRA==
X-Forwarded-Encrypted: i=1; AL+hErGEkymvxD47ZaLpu+OGpo9Yywo61u3yE2WRCiBiI2OhSvLcwhhHUo1iSZ+Nl9Oiow2NIyHHJkXCAUlr@vger.kernel.org
X-Gm-Message-State: AB4q+uEzK8c/wPzqftPpDycqu+6AQGw9Y4+upp06P5B/9DA/AMyA40kp
	29Cum440MxGIkWrvz+FWsjYy63XebH7ZHNh9zbmG4hocJhipYwDqa7VaVTwxDyNdMSt2TZyndLl
	lm+fhFjBc7FIDBbvS+6ctjr9DFqX+PRMT9dfoF2W+BUwmXWNB7jMAp4m9fhxgo2sO
X-Gm-Gg: AZFdTZd3s7uhGx0X2UpOKoN8ec1eP+omu1Cd71U4W4r4LeGwmb0BZYo1nb4WThrmvjW
	vGOHmycuLN/i8rc/NGsuYwn3C2nmW82EKS6SedPc/AYbjfCcd87Ke2JB+0LS8mwDi7D4uWLJ8tG
	VfKFMLwwWlpiYfLh79f1nfiI8kRiOgzviEudVWkjke2EoBCD7F0WdKW1hs82/6sGfro/i/+wk1E
	vFm339OvuqtW7amgsmEpCb2+ZSWT7TekE37tU19LFF4Une/07rPEDhLi+nSs69H1zJ3dfWwPqG3
	x6XivwlGWhAd4bdGfkD6Wv/Y3nxMwczW00TSYaIz2+0u38I3PQZBrnFR2r7RXP2moY3tbJkjvq0
	xOYLJS7uzjrv2KjD2pPCCwe7F6CHw3twXCKP/Vdxz+PaUmgkclzrdWLjs6q6pwZFSzovK803DrV
	YF5KiYMHKEbB4yf9zObnzB8W9EqxfirJYEp4l/hZYzi/ybBfk7mr/oCDsderUiiCJD4ZbztEAt
X-Received: by 2002:a05:620a:a7ce:10b0:93c:7040:bf7b with SMTP id af79cd13be357-95627c1ed46mr283484985a.9.1797951100990;
        Tue, 22 Dec 2026 06:51:40 -0800 (PST)
X-Received: by 2002:a05:620a:a7ce:10b0:93c:7040:bf7b with SMTP id af79cd13be357-95627c1ed46mr283480485a.9.1797951100440;
        Tue, 22 Dec 2026 06:51:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d66c3sm1992211e87.7.2026.12.22.06.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:51:39 -0800 (PST)
Date: Tue, 22 Dec 2026 16:51:37 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
Message-ID: <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
X-Proofpoint-GUID: SWVWjML0a89aNnUoDf81XLLbsxqki7Bq
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2a8e7e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=6H0WHjuAAAAA:8
 a=CevhCPv49VB_4WOXI44A:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: SWVWjML0a89aNnUoDf81XLLbsxqki7Bq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX4ms/ejRcGhkU
 qB238VMUCx2zBOhBMHiia4tEo9Hfrk3A4VPhG/R2NSc9K7QI65pvGNZ//WczjrSn0qmmURiy2wI
 eyIguecPuHmWoPGaf1L5FHugFrntoTw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfXyGBj2pzRYDs6
 ip5F+Pn63E+Q2ACBQAH7MSzESjWT6xl5HsEXLzpufsHsRn5ZzQWRp9LbaLky3nn4O1yq5VTH4jV
 Sy4hD7o8EyQFrpnhR5z1XgOht4DoDnC6P7bW5WHSt3Eb2/QH1laJvzzwJpuqAaXTa20l12Xd+lS
 mTAT9YkCYdFPsHy5bnhQQWUe6cpvcltngQQ1X/gYc2WnGjQSg/KRwZkNip811d6lMGoEuBWoufQ
 BW0QFt8YMyXQFRYqpelI3QqXTc0ixPEGrR6NrSdwdjOfCKriVNUSugoRAhyxrvg/aA7d/NXcsqR
 ASCFYoiHprLow1jr69bstUJ9NCN5iECD2ARmkAcCLDGGBmE4+08ChvdYJVylTF9WnRQ3TxTvHKc
 R3fsVB70z61HdUNl+WELVOE5fsFNhhlyBhwfUErlr+LKtK6BbLHHq85BAVexrbyjYOJQvllS6tn
 DPiKVDKiju34uCNBREQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220043

On Tue, Dec 22, 2026 at 03:32:20PM +0100, Luca Weiss wrote:
> Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
> and the display panel. It can support lots of functionality for various
> kinds of 'display enhancements' and can be controlled via a one-wire
> protocol (via the 'wakeup' GPIO) and via I2C for different
> functionality.
> 
> The basic version of the driver makes sure the resources are managed and
> the chip gets enabled and disabled properly when the display panel is
> turned on and off, to make sure the IC doesn't use power unnecessarily
> while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
> without further configuration.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  drivers/gpu/drm/bridge/Kconfig             |   8 +
>  drivers/gpu/drm/bridge/Makefile            |   1 +
>  drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 +++++++++++++++++++++++++++++
>  3 files changed, 236 insertions(+)
> 
> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
> index 43f4e0cc9bd2..e970614e523f 100644
> --- a/drivers/gpu/drm/bridge/Kconfig
> +++ b/drivers/gpu/drm/bridge/Kconfig
> @@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
>  	  The PS8640 is a high-performance and low-power
>  	  MIPI DSI to eDP converter
>  
> +config DRM_PIXELWORKS_PX8618
> +	tristate "Pixelworks PX8618 DSI bridge"
> +	depends on I2C
> +	depends on OF
> +	select DRM_KMS_HELPER
> +	help
> +	  Pixelworks PX8618 DSI bridge chip driver.
> +
>  config DRM_SAMSUNG_DSIM
>  	tristate "Samsung MIPI DSIM bridge driver"
>  	depends on COMMON_CLK
> diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Makefile
> index 15cc821d85b7..597c443da235 100644
> --- a/drivers/gpu/drm/bridge/Makefile
> +++ b/drivers/gpu/drm/bridge/Makefile
> @@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) += nxp-ptn3460.o
>  obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) += of-display-mode-bridge.o
>  obj-$(CONFIG_DRM_PARADE_PS8622) += parade-ps8622.o
>  obj-$(CONFIG_DRM_PARADE_PS8640) += parade-ps8640.o
> +obj-$(CONFIG_DRM_PIXELWORKS_PX8618) += pixelworks-px8618.o
>  obj-$(CONFIG_DRM_SAMSUNG_DSIM) += samsung-dsim.o
>  obj-$(CONFIG_DRM_SIL_SII8620) += sil-sii8620.o
>  obj-$(CONFIG_DRM_SII902X) += sii902x.o
> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/drm/bridge/pixelworks-px8618.c
> new file mode 100644
> index 000000000000..eb0ca8941a83
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
> @@ -0,0 +1,227 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
> + */
> +
> +#include <linux/cleanup.h>
> +#include <linux/clk.h>
> +#include <linux/delay.h>
> +#include <linux/err.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/i2c.h>
> +#include <linux/iopoll.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/regulator/consumer.h>
> +
> +#include <drm/drm_atomic_state_helper.h>
> +#include <drm/drm_bridge.h>
> +
> +struct px8618_bridge {
> +	struct drm_bridge bridge;
> +	struct device *dev;
> +	struct gpio_desc *reset_gpio;
> +	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
> +	struct gpio_desc *ready_gpio;
> +	struct regulator *vdd;
> +	struct clk *xin_clk;
> +	bool enabled;
> +};
> +
> +static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_bridge *bridge)
> +{
> +	return container_of(bridge, struct px8618_bridge, bridge);
> +}
> +
> +static int px8618_bridge_attach(struct drm_bridge *bridge,
> +				struct drm_encoder *encoder,
> +				enum drm_bridge_attach_flags flags)
> +{
> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
> +		return -EINVAL;
> +
> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =
> +		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
> +	if (IS_ERR(next_bridge))
> +		return PTR_ERR(next_bridge);

Should it be using bridge->next_bridge for storing the bridge?

> +
> +	return drm_bridge_attach(encoder, next_bridge, bridge,
> +				 DRM_BRIDGE_ATTACH_NO_CONNECTOR);
> +}
> +
> 

-- 
With best wishes
Dmitry
