Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309154;
	b=kh5vUnX5n3ULyao/8Akn7ljJzJ5MdEMB8WvEl779Ao1hWOXvW3Y85T2kptlHKpy2mNSM
	 odVOHvFy/CfBR5Nh0mUrKjvIo2qVDib1PODbFiz7uYhN92L3oMEQj2bAG77zVPALNSeXL
	 0EfQgWEAqMLTOBOGIAUYZNnBbUbcI4fLsDzjcjBu59S9OhF4L77WVNeBQuYSznlqdQR1/
	 6P7o1KNvISyEa3vpkQ14479I5RBSJzavCRVOIoeb5tb55CLfa0pTtAW67vFfaSFAJYzKc
	 +RvWsMiJm73HDiA4CRPWMzW8c5i0Zch2u1O6WXgjaobyqcRgRgWg6ofJQGTTgSP4cdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wASjD5vfpTbmMcjRtJsqxJk9m74j0hZs/senTQngPik=;
	b=xoa8vakw9aRGHRnQfV7fkep//Wuo6NUuBr2CGYjiJceb8mV3a7I2ldytTgmvXinX6VcQ
	 DWcOD9txC39rf6PaVx0iVV+IUsaw/HiLjucqIxUZF5/LrpIedbKrPHCyZO7wLEvI1Y6VT
	 CCez1s8eQXZTnX6U2BO1OLDiDem+R9FrH1fizXWwmFJPRDdsUMUo21lLjjGl6SgIEcHaJ
	 843jNHAbnwFbgHaUlHtyqqs/z4aZfg4QYYns4QusboU09ek6qxN2P3DpLNuYNLuNVSXZS
	 V/AECUwcvoXIOe40MDhKaqGXxBO1FAt4izqWOW75o+aSJJ0ZDboXmTS876Rg1F8LcMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NjRApCzW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fA1HBey4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CFE606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NjRApCzW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fA1HBey4
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GRo63215759
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:32:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wASjD5vfpTbmMcjRtJsqxJk9m74j0hZs/senTQngPik=; b=NjRApCzWwIEqoT+n
	p/4dOcvziSM2I4W9vRrmkm9x7CLV0MDzlMoFzFk4ngxqXFHGloZISWvYQ3C8budH
	qBUsv6u5F2wToNDc+kzZB2aZd+c6OiSdLct8lN8v/yDnio+YPblbLTczi7VnQegw
	9lceaIg7Petsx08kq5yoVWCieLFiOYS/QPoHK/kPoPq4JqezNmz2B06oXxSV6utY
	Zkj0daYapChUGXvXmceerdYA18B5I0g4gOSnmHtdnnu0I0ADZr2+h0zKELe4PryD
	6ZFcT+BWMv4dm72GMso9S1yH6oDbHRJgRbCzBJKVU7vPS46x9OoRNkxL+c1+IiDW
	+4QCqA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gsaw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:32:33 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0717e54b0so4046505ad.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797309152; x=1797913952; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wASjD5vfpTbmMcjRtJsqxJk9m74j0hZs/senTQngPik=;
        b=fA1HBey4oogEEwtjhdq6/s/eg955KvGqBSuCHUxgt7kP/TDQ/EGsuHT2wziauWH/a0
         08MR9vEbsv6E/69/bDfVmvlNCJmznW1y10nFJZga0jTWAk3TqGlhobjYE7b2rAgAEwMW
         wAHx0hNh7T1EACZ3ss1+GhEy+GqLBsN9DAN9B8u/MehaY5le3FAfBPiwZ3kILYeqwG5b
         8zcsBgWPD6z1g2rWMw/C1/5dt/HEYL+EshMkXqJzktQyTYOTltSCVfeNwNnPICxocTn+
         iugGmoNgjYsfr9NzoA0rpIwPKanCzSjpp9+eTnYYZzuhXzFBFP+o2EdjPe+VBdNqZr/e
         P77Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309152; x=1797913952;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wASjD5vfpTbmMcjRtJsqxJk9m74j0hZs/senTQngPik=;
        b=fffhnniSHHxH63IRhWIaT1V5eAnydTUWtnIHduONWu9y+AOuwHWoCdNi+IZ1ucfQd6
         Vn9aRcVmBnSNEy/JLqnM4XQnOZUijQGVEcMiY+0N6gP/pp6rxFOGXuD7EXg3+Wb2RlbW
         mqS99RvVKzg6Ase9gPwOniswFBQC1/n/FiKukHAmIaXVulm4bC8n1PqIeENgtZ4Trq5h
         YyiwMqZRab+CBrgR4lbcMH9E+QRnB1Bg6HD4QCzTtxutaM8xioWvFZOM/NmVmw32Lr8O
         ndDmJCxmdnArKAigmRsUnyLTYzxwhs3LcfWr+xRH85O908ga7JM5Kp1C9Q7lW6/EE+1n
         JW1g==
X-Gm-Message-State: APuU4Z8CuPNxqJ3rDFCjAIO2K38Ci23ovlACmzxhrLPECyPnnPs5nxcY
	RQep7mjvk/oBIEKw5XisCXMceYAJi5fQgoqMSUDI9W9pcYxwGogLlPW5cIoqfBxownQDVJRRBT8
	PO+I939SU1VURfNamIETAnsQaxSNTEzOlcCvDxDklQT9nNXuOl8BT50syEd2IetWUcWMoMkZh
X-Gm-Gg: AZFdTZc1/nzw02WqBu1XS0JotFmJcOm5Y0TxBXUw+Acd8v1xHX6AQkife0Xrhf7Gv73
	FNZDaej+oU1uproIbqhEIpQ6OjkFa4KWXWlM4iSdgPu4oogAWRkyzaKei6jwi5ZzuOR5JOnFuws
	wL/tVfNt55fRCT8ebpxY3mx/b/A1LK6TtS70ea2wiAuh2xzLYRx6aGEZKo+pphqOz5swaIjYyNV
	MkvGkjPVaKGZEUBM0kpVIpFc7WH8EHf8Hm+iV4OiDfjH2iB4iw8cvGBGl+yMj7XvrLQUB5kAbwB
	ov9hfl47uKnK4nx2I9OKelgznFWLHj8Z4I6mCRh+OYukI8HHt/wfBOjUxFTSDoat8sURxdrf+Nj
	zsHiyX/MtxJoCxYAMllrzpendC6vhkMxp7koGIT208YXhCBuSbZzsPoXQ04vXNMyEFzFKcTIu33
	w=
X-Received: by 2002:a17:903:26c5:b0:2f0:7f99:e46b with SMTP id d9443c01a7336-2f4a93e0380mr66090575ad.47.1797309152420;
        Mon, 14 Dec 2026 20:32:32 -0800 (PST)
X-Received: by 2002:a17:903:26c5:b0:2f0:7f99:e46b with SMTP id d9443c01a7336-2f4a93e0380mr66090375ad.47.1797309151921;
        Mon, 14 Dec 2026 20:32:31 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6a99sm4756445ad.60.2026.12.14.20.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:32:31 -0800 (PST)
Date: Tue, 15 Dec 2026 10:02:27 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: Add PMIC thermal support for Agatti
 QRB2210-RB1 platform
Message-ID: <ayDC26cqsLuvOaVb@hu-raryan-hyd.qualcomm.com>
References: <20261029-pm4125-adc-thermal-v2-1-8f405d9dac96@oss.qualcomm.com>
 <sashiko-outbox-189462@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-189462@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxNyBTYWx0ZWRfX0jDewvwMWQxf
 5XUb97A3SWuloVQyhUh46s+GwwLhgEHHXL9f8igGDa1y1LJuy87J9xidUNPJDF5vsbRYwg8BoaM
 tVSBbjOXcnL88Az/mMYF/ekSIyaRVRY=
X-Proofpoint-ORIG-GUID: 4tehC2yHc21Vnhu7HK0N0RdI8SWwm6mv
X-Proofpoint-GUID: 4tehC2yHc21Vnhu7HK0N0RdI8SWwm6mv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxNyBTYWx0ZWRfXwaq5EDEUIXeN
 BBQuSEP7wUWvgjCuaC3sJ0uoUteiZV9VgBNydvw3rcfDbRCkGSyLXRuk1BNkXToFWvZqm+nTKio
 80GqMTEk+08LuJHyRgsSrB5ay0kMQTIbFLHdkDPhBJyqYv+vanGYLOpZH7P9loXok7f9KG6w0hB
 5GCgmc/RdxmVcsrjnQKh/Kbvxp2aEt6gzEoovuO8rAb3LeUrPpG04tnpPBypUbqKQC3hzBlWmsY
 cu+i0AwxKSV6EJinu3v2Dita070OTCb3sdar9Qc6KlnxVRGl7JpbeV3gdbP/SfIPJ6U8+Ce6mOb
 3k6aY6BnEXLb4EhyFtODQnV0DEO78mVFDk3E7YPvgLfjSJ1IfiaYucHuyNKlfzxFJWzNbBARPFs
 xPpNCJ/P+rzrAC3xnQNvGaVXNDNDMMyrCVs96jD4w0naf77AGKhz4D/2ltAg3TXACiDfD3w+DhY
 jjK/AXes4a/YgfUujDQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20c2e1 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=je25A29KG8k0jPZxrgsA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=uG9DUKGECoFWVXl0Dc02:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150017

On Thu, Oct 29, 2026 at 02:02:18PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential issue(s) to consider:
> - [High] arm64: dts: qcom: missing polling-delay on qrb2210-rb1 ADC thermal zones
> --
> 
> commit 38fb45777755ec6c570eb782acfb19540ef209d8
> Author: Raj Aryan <raj.aryan@oss.qualcomm.com>
> 
> arm64: dts: qcom: Add PMIC thermal support for Agatti QRB2210-RB1 platform
> 
> This commit adds PM4125 ADC channels, generic-adc-thermal bridge nodes, and
> thermal zones for the msm, quiet, and xo thermistors on the Agatti
> QRB2210-RB1 platform.
> 
> > diff --git a/arch/arm64/boot/dts/qcom/qrb2210-rb1.dts b/arch/arm64/boot/dts/qcom/qrb2210-rb1.dts
> > index bf6fb12ad9906..17bc2b984c75f 100644
> > --- a/arch/arm64/boot/dts/qcom/qrb2210-rb1.dts
> > +++ b/arch/arm64/boot/dts/qcom/qrb2210-rb1.dts
> 
> [ ... ]
> 
> > @@ -33,6 +34,68 @@ clk40m: can-clk {
> >  		};
> >  	};
> >  
> > +	msm_therm_bridge: msm-therm-bridge {
> > +		compatible = "generic-adc-thermal";
> > +		io-channels = <&pm4125_adc ADC5_AMUX_THM3_100K_PU>;
> > +		io-channel-names = "sensor-channel";
> > +		#thermal-sensor-cells = <0>;
> > +	};
> > +
> > +	quiet_therm_bridge: quiet-therm-bridge {
> > +		compatible = "generic-adc-thermal";
> > +		io-channels = <&pm4125_adc ADC5_AMUX_THM2_100K_PU>;
> > +		io-channel-names = "sensor-channel";
> > +		#thermal-sensor-cells = <0>;
> > +	};
> > +
> > +	xo_therm_bridge: xo-therm-bridge {
> > +		compatible = "generic-adc-thermal";
> > +		io-channels = <&pm4125_adc ADC5_XO_THERM_100K_PU>;
> > +		io-channel-names = "sensor-channel";
> > +		#thermal-sensor-cells = <0>;
> > +	};
> > +
> > +	thermal-zones {
> > +		msm-thermal {
> > +			polling-delay-passive = <2000>;
> > +			thermal-sensors = <&msm_therm_bridge>;
> > +
> > +			trips {
> > +				active-config0 {
> > +					temperature = <80000>;
> > +					hysteresis = <2000>;
> > +					type = "hot";
> > +				};
> > +			};
> > +		};
> > +
> > +		quiet-thermal {
> > +			polling-delay-passive = <2000>;
> > +			thermal-sensors = <&quiet_therm_bridge>;
> > +
> > +			trips {
> > +				active-config0 {
> > +					temperature = <80000>;
> > +					hysteresis = <2000>;
> > +					type = "hot";
> > +				};
> > +			};
> > +		};
> > +
> > +		xo-thermal {
> > +			polling-delay-passive = <2000>;
> > +			thermal-sensors = <&xo_therm_bridge>;
> > +
> > +			trips {
> > +				active-config0 {
> > +					temperature = <80000>;
> > +					hysteresis = <2000>;
> > +					type = "hot";
> > +				};
> > +			};
> > +		};
> > +	};
> 
> [Severity: High]
> Will the msm-thermal, quiet-thermal, and xo-thermal zones ever be polled at
> runtime without a polling-delay property?
> 
> Each zone is bound to a generic-adc-thermal bridge node, and gadc_thermal_ops
> in drivers/thermal/thermal-generic-adc.c only provides .get_temp without
> .set_trips or interrupt-driven trip support:
> 
> drivers/thermal/thermal-generic-adc.c:
> static const struct thermal_zone_device_ops gadc_thermal_ops = {
> 	.get_temp = gadc_thermal_get_temp,
> };
> 
> When thermal_of_zone_register() calls thermal_of_monitor_init() in
> drivers/thermal/thermal_of.c, omitting polling-delay sets *delay to 0
> (leaving tz->polling_delay_jiffies = 0):
> 
> drivers/thermal/thermal_of.c:thermal_of_monitor_init() {
> 	...
> 	ret = of_property_read_u32(np, "polling-delay", delay);
> 	if (ret == -EINVAL) {
> 		*delay = 0;
> 	}
> 	...
> }
> 
> In monitor_thermal_zone() in drivers/thermal/thermal_core.c, periodic polling
> is only scheduled if tz->passive > 0 or tz->polling_delay_jiffies is
> non-zero:
> 
> drivers/thermal/thermal_core.c:monitor_thermal_zone() {
> 	if (tz->passive > 0 && tz->passive_delay_jiffies)
> 		thermal_zone_device_set_polling(tz, tz->passive_delay_jiffies);
> 	else if (tz->polling_delay_jiffies)
> 		thermal_zone_device_set_polling(tz, tz->polling_delay_jiffies);
> }
> 
> Because these three thermal zones only define trips with type = "hot" and no
> passive trips, tz->passive remains 0 and polling-delay-passive is never
> activated. As a result, after the initial registration check, tz->poll_queue
> is never queued and the active-config0 hot trips at 80000 mC cannot be
> detected.
> 
> Should these thermal zones define polling-delay (or set polling-delay-passive
> to <0> and use polling-delay = <2000>) so the ADC channels are periodically
> sampled?
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261029-pm4125-adc-thermal-v2-1-8f405d9dac96@oss.qualcomm.com?part=1

When we enable the cooling-map for this zone, we will add polling-delay 
as well.

Thanks & Regards
Raj Aryan
