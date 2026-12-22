Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952261;
	b=SFbelNXuZ6DJYz74AIJqVT/Io/6XBRw+o/H8Lqg6HOkUWMkDozUlzYFCT3AD+7PZZXA8
	 qUy0GbX1Dd4NC7zjcCcvDrNLYijPdJrQpU1sMpUe3sCICeAEy94GzJgLNQO/mxaNW5fE/
	 mYQ1Bv06Ckq9X4Q9hc0Rx88U1MiyzHRct0nF/+vImypGmQ70DaXqDfhHKnLm2TiftlDx8
	 sYM8OFSbxjHnVdzN1TbblboshKvgEnPeEJagXw74J9VeEo9bsKgVvT6tdb/sF3EjVbif2
	 uiqLrorEVvne8guuS+kJruSsvrjeF6XoIKat1ElqsZe+c68JVS1k2lsmn82sB6ou2QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q0XP+LjyDgzlFFFIqBR+BUKnA8e6H1IZGNNG9GnYXZg=;
	b=M8L+f3Chp4nvYb06vYiBr7L5D2xzTUFjnnZ29RmEKXlCExgoTtlIBlUKTZISeyUqqgkZ
	 k4gUiD0Tmu42LVkLVjgUU0Q/4IkVuVkYDa2lMHoJkqNUGjJXJUx8OZ+J0kmGmak1dL3QN
	 3pBnYROSMXxQLineADjs2PfJ9fKqPbSZ3lymjqACkImN3NAlSW59QbGwV3FZv9nyEkQZr
	 rcMV2lpxv5EUebelfV/wTs7Z5iBwI/QlFHReT55LGPRq3NpCQiC569Fy7JxWonCTOaV8R
	 KwYi70GLOEB+Uf/7RxJAz0EuZeK0dCQOwwHTX9e/vFXDtcCHmCbJygsXbOtvgHc0BtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DASNhhgz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UeQoSGOT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E18606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DASNhhgz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UeQoSGOT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELMWr1773698
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:10:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Q0XP+LjyDgzlFFFIqBR+BUKn
	A8e6H1IZGNNG9GnYXZg=; b=DASNhhgzAmE1gfJc+cSPNRXodNPNHIEkpDYTNx9M
	PkFMeO5YjrumBlsbZpphEsQWYA9HqospR/DuhL7r0ZSXJ3DuuSL7XaSk6TJTAiaa
	Vdr/V4YDfcS202mORbK1cz5WGIWnDbgsdxvX939PczGfYvNjm5eJYnIzsV/+5jJ+
	1lh4BsKSFUqekJji3XuS/FuI5lrGwKDpk2FjygPhHtFFdpa9Ld619L5uTDAKp8KO
	9UJ51qZEXrkFNHpUCOwTWhMECrQ21AynKBRibit6F2DWg12vfXbDKa6F4YOpCgDh
	Dgk4r8D6lVhX1Jn2uyZM97aSwNBVotsPAb/DNVQT/cvbGw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqr7fh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:10:59 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd84a47263so86449137.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952258; x=1798557058; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q0XP+LjyDgzlFFFIqBR+BUKnA8e6H1IZGNNG9GnYXZg=;
        b=UeQoSGOTLOJDEnMGOWr8TNtVknPdWEOCWB8mETGCeiiyFIH58AObaPuqKlXvM3gemN
         dgUpWdPXcsKF+Dm2DvGUqGVOWRyHU5kCeB3UrzWaV3kQAq+dJfQSIQw2UYHfsLVlKDS4
         5HUIc1mh23Xu6PAdiACKogD6tOsqwHIRGPX6tJfCopEwpkcV9ijxMOD8zgPe2oXVhCyn
         2Z1RNbdX0Hi8yXejE5/KYixOKuAxzNlJls7kAlv4ozY5WF+NlN2WKEeHE3mXSNHbdONf
         r8OkNrz+faJ0Qg4ThhpqmPgv04w7SUhDnkreBpzA/mCyQLSsU5LVNfqWLzQTTOn8B39l
         LICQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952258; x=1798557058;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q0XP+LjyDgzlFFFIqBR+BUKnA8e6H1IZGNNG9GnYXZg=;
        b=tTwf5YBaPuDntiova7+J28h72UlCd0Fdq5+P4MbuZfVpVlCBRB38sY9+4s7b0DQM0x
         DRIIbfZOz2saod869bw/OAaYmnUgAwKLEkjO3FErHcZ1X3dsSlZFIu/qlY3CH6QWmB6x
         7a19ofy1T02hPt8wvuoiIExR5eRCF+48eN1TPbtOfspBBa1MbjKXubQzizSRMLpeD7mn
         LurSDWkvyeGq69ZZXqlrYTom5Ca2ztG+3Ia79ZZoTXk3U86l97Tb/ZNTvpriSCCZcNeN
         nWnm+RgYfrxnXkuAUIriX4LDMfJIQ3VMX0QtNyYVlcyMgiAmGNoeA29J+BK4/0dkD9HT
         iNGg==
X-Forwarded-Encrypted: i=1; AL+hErFbmrSF8XKv6UpQUPDHOPAASvuMvrSoeo2UrctYRV9fQBY1pI+sk/BCjoeGPEVX2MLeowGsQqly0MNd@vger.kernel.org
X-Gm-Message-State: AB4q+uEI05tFIbjtYQDn3ovATcrJrTO5MGQnm9GDuBESI9wAXA/loloy
	4tDBAwmXkKTmwj5RmcbVocyCHRQnl/bn+hVGY0TLX281NALLbizSz32JlqzGGFM/wsllOvtX8la
	ckfxv0uQwdTOvwQPDOtB1iQm8OScnRRsYBH7XL4n9TcOHqBtMCcf5/rhybo9SFHEA
X-Gm-Gg: AZFdTZegGkABns/5/j0LpPEnGJcHYwz64KsSeFHj+tI15tOPCte2O8XGnNUc0NGXR7K
	X7X96t4DIb8CfD1C5lKUNGssjJTSxO5ofL2mTWlikZ2kCPa7ASi9fdhoiArZIwCBUtEnKoLbKlf
	8o98QSKA/y92nkiYbYazeKQkHDbaxwJo5nUEmQuBcPRd0CBWK0dJ3ybMGXaz7+0vOV3hLZAA0b8
	66TaOQV22vmDDMER1mUytB082SILsAfxPLVfhcEf47QsuvdjTcEnn4jfOUgUG6KrDSqmSgU3H1i
	0bkBjeSMvrJWy9matSo6f2DzO0EuHv1r2MXXm9ajuMhWhfSl7wDzuk/LTQ0Iob+6OXQBzNok/qK
	09d6fFTPFgpHZQ7fz24Jy8jd373DcSnJmFYJy0HG2Z2hT57khOVktpGZCXaEOgVrKPzX3GNmLBk
	9TPlWxr6bWUGf2dp90NoxBkoxtL8MB090nlPraEqiWYz4lmUBuyoEGXNiJf6s4+1i2pWjQ4sEA
X-Received: by 2002:a05:6102:b10:b0:7cc:2fd1:7143 with SMTP id ada2fe7eead31-7ddc000cf22mr756396137.17.1797952258094;
        Tue, 22 Dec 2026 07:10:58 -0800 (PST)
X-Received: by 2002:a05:6102:b10:b0:7cc:2fd1:7143 with SMTP id ada2fe7eead31-7ddc000cf22mr756316137.17.1797952257569;
        Tue, 22 Dec 2026 07:10:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258bcsm24761231fa.2.2026.12.22.07.10.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:10:56 -0800 (PST)
Date: Tue, 22 Dec 2026 17:10:52 +0200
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
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v2 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
Message-ID: <l3jvjga5p2zrfnfygoyfo2asmujkybfg7ud2zblhyi54qbrpqa@slyykg5a4umq>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
 <ubhgzec7lanq6kuwfcsz3pwb63rhytnf54nz5xvhr5gulfwhnz@jdhv6yu2hzfz>
 <DNRCN5VBMAG8.53WSQU3GYK0M@fairphone.com>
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
In-Reply-To: <DNRCN5VBMAG8.53WSQU3GYK0M@fairphone.com>
X-Proofpoint-GUID: xKlh_8jKf53_MJWb0Icnp5weAVR01WU9
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2a9303 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=6H0WHjuAAAAA:8 a=MWjbUfh-XFPxh6BrjscA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=sptkURWiP4Gy88Gu7hUp:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: xKlh_8jKf53_MJWb0Icnp5weAVR01WU9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX8rP7bB5QY8AM
 iSWDXzAg36V09re4qq2lxJfJhpVmyRJH1listWCwQ2uosEFDSZPY0RQIvfXffikz197DtdH1alF
 8q/JyfAMUvnr4/ZsiASEQsjwBwdDS3U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX0NZPqoP6+NTC
 n7k7yxD1+pWozDznuiApBo6n9X+qamYI3Vzyj8RdkVJgy8T7XVjDA2MzJjqf9b562wUWqQR09MJ
 Gg9F/mJQnxe3inJSfcLUvJVBqPNl0595TXoRNj11J4RrA7ZUhMt2Y2iJNHFIJGGgGK82eZ86PKF
 5I2TPJxGYa9e8E5JIWDlmP1yLyD1SHjcEMTxgPcVH++1XfqSWYgdYgvB94UszleQPlvUqY6R/mK
 pCiA092kEsbUJsOnyBcD4FoK5b6YLz6qMZ5QvaW0IY27dsu/2FMHl/Xq1usODkVNFrFzJ/i6sjR
 vEBXctg8ikOtO7tacmmbHypU2B964P6tCy+16QHc/EKuG8denvuxod07XIua00Pq5nYtNPVvhte
 t8h1sZxQmvHbae9OgkpPFEQbMQ1nC4YqHXffCfd4EENWvWZaNiiaV1tHeW42dMy8yJ284tA9xP3
 j8u/jXNErqlgMaQuNeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044

On Tue, Dec 22, 2026 at 03:59:41PM +0100, Luca Weiss wrote:
> Hi Dmitry,
> 
> On Tue Dec 22, 2026 at 3:47 PM CET, Dmitry Baryshkov wrote:
> > On Tue, Dec 22, 2026 at 03:32:19PM +0100, Luca Weiss wrote:
> >> The PX8618 is an IC that sits between the SoC and the panel to provide
> >> adaptive tone and brightness, color accuracy and HDR upscaling.
> >> 
> >> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> >> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> >> ---
> >>  .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
> >>  1 file changed, 118 insertions(+)
> >> 
> >> diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
> >> new file mode 100644
> >> index 000000000000..34334fcb9896
> >> --- /dev/null
> >> +++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
> >> @@ -0,0 +1,118 @@
> >> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> >> +%YAML 1.2
> >> +---
> >> +$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yaml#
> >> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> >> +
> >> +title: Pixelworks PX8618 DSI bridge
> >> +
> >> +maintainers:
> >> +  - Luca Weiss <luca.weiss@fairphone.com>
> >> +
> >> +description:
> >> +  The PX8618 is an IC that sits between the SoC and the panel to provide
> >> +  adaptive tone and brightness, color accuracy and HDR upscaling.
> >> +
> >> +properties:
> >> +  compatible:
> >> +    enum:
> >> +      - pixelworks,px8618
> >> +
> >> +  reg:
> >> +    maxItems: 1
> >> +
> >> +  clocks:
> >> +    maxItems: 1
> >> +    description: Clock connected to XIN pin.
> >> +
> >> +  reset-gpios:
> >> +    maxItems: 1
> >> +    description: GPIO connected to active low RESET pin.
> >> +
> >> +  wakeup-gpios:
> >> +    maxItems: 1
> >> +    description: GPIO connected to active high WAKEUP pin.
> >
> > You mentioned that it's a 1-Wire. Is the actual W1? Do you have an idea
> > how to plumb those together?
> 
> From what I understand, if you pulse this gpio N times, you send a
> specific command to it.
> 
> These are the commands from downstream:
> 
> IRIS_POWER_UP_SYS, (1 pulse)
> IRIS_ENTER_ANALOG_BYPASS, (2 pulses)
> IRIS_EXIT_ANALOG_BYPASS, (3 pulses)
> IRIS_POWER_DOWN_SYS, (you get it...)
> IRIS_RESET_SYS,
> IRIS_FORCE_ENTER_ANALOG_BYPASS,
> IRIS_FORCE_EXIT_ANALOG_BYPASS,
> IRIS_POWER_UP_MIPI,
> IRIS_POWER_DOWN_MIPI,
> 
> I haven't quite wrapped my mind around when I2C control is used, and
> when this GPIO pulsing is used, but I'm honestly not too interested in
> this, since probably all of the fancy things this chip can do, can
> anyways not be mapped to upstream DRM interfaces, I assume. Downstream
> is using custom ioctls with custom user space hacked into the Android
> HALs.

It might be interesting to discuss, what the chip can do and what you'd
like to be supported in upstream.

> My motivation for this driver (& series) is purely that this chip
> consumes quite some power when it's left on, so we need to power it down
> to conserve power when the screen is off.

:-)


-- 
With best wishes
Dmitry
