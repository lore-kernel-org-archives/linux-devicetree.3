Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253669;
	b=cJPfiapuvVHEUca1n31KTA2WKB8dRPnFqxcSHkKTyIVGxk/JvETy+TeY96x8hIA5cN4y
	 7xiHDTPQ841aP30GJlR+aCu01tuAURzxGU5TOcE+Aykm2JDLMPGLlsSWk/LWSjtyNt4Or
	 vs9oWrBxr93Y1jSak3EtNnTYDpB1rmctQC6mRDQMwNOM7Uk3PnXHCmUlnOrO2bgT0UClS
	 lVtYdIgt3oE91LGC379wzISDAqSSPHPtOsPaMh3B9VgRboQ++ILtu2QPcGwdQHX3RYUB7
	 Gjfae+P8QJkH7fdnWEqoymP3ys0Q2iNGDhvcChSd06reApnJpSE52UgBSGWhpn6yEfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253669;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9fud7WKectelakvgHmg4Y15vqhiVmsABQKHoJu5yc9Q=;
	b=nzagvu8rzm8eB0aWhPHIH630rix0o7J0QNHdFGadszOH91XhAzfBJPBlDuaH3nNEi95n
	 +JE3N/uW0QHm0bAcDvhT9HOWT+xGJVNKLxW/IZdztUD3NxH0Pjr9jwqYMe21v7gbTyMAe
	 wESa/FztvuztIPOOQ/Rm6TkDE5x31VGZmibQRGHj6Arj7deiX9hzpbe/NZ6bAGgIPSvoA
	 BWZfsMytvgDJH2HUmquS4VgpXYdf1sI9oZbF91d1MnPRS2BOH2LxtLL0JZUD949AGrfBF
	 1KjomnnQrA/ezTWF0MBHnPqYVuLQWi/UuxO8HAvmpDWKlliXxCg8XeqpMWQUM6537ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLgASlHB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eTp6r4H0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29188606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29188606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oLgASlHB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eTp6r4H0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKwJ1197363
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:07:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=9fud7WKectelakvgHmg4Y15v
	qhiVmsABQKHoJu5yc9Q=; b=oLgASlHBOi7VmUjm/zk6z4Mz7SyXp3ku0eDwrczW
	G57UVTcsEbO9G9bUmPkFSFLEhmfLMb1gzAWsWapZdPsqmqsQeg5MXQxCfLyFVBnn
	wyMqEbpPjHSv5QD76pOjGvZMYiIW3tKLtgkjug0uU+luejb/dUNaBMfO5fOsaQar
	/QyP0vmGd+XEW5dZXVWaUffXSQFuk5lUD3Buy0rkbrw0lJ52KhZc7mK6aUkiph5B
	8l6vvEtdImXkL5mxt5oYKOR2FL3Qzg9hyOknHUFfOCrTKiiD9TPboKY3sNynK3ke
	zlpOe6hkOnrl1lnHhWvjMnz828tyrB7GhZoUYpR17QKJQw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8dgy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 13:07:47 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923d6121736so82954516d6.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 05:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253667; x=1797858467; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9fud7WKectelakvgHmg4Y15vqhiVmsABQKHoJu5yc9Q=;
        b=eTp6r4H0wrw6kX8jbZULZiSnxybLixNH8GnEgIaV41VnrLn4FZ6h8hmqtvdsqXP4Um
         AE3eePxDgmHqIVIEEMtPtOyIwQ4zJTQI4AMhVGEQHuUSmWAfJWw+PwhCKEct1zuyODf1
         0j6nad67S6Hv244oclfCPzJ1EZdNrKzmyOqYcuBfhUHg9CQ4WbLUeAQEq1UUsPsTV41t
         haRv6JiBusFvODnrw6uj3SnqkFbSBTQG6GzKp1vrviHTDzu2w1aAQWqMXXSH0Wz83mal
         94cEy0RH1HYQ1trlQYEXWwFAg3uy1SXz+nx1+yLmGzIO7YYmXMdGieRxlWBhH4VQT6EA
         rd3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253667; x=1797858467;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9fud7WKectelakvgHmg4Y15vqhiVmsABQKHoJu5yc9Q=;
        b=aIxak5riY2ygOiFGJd9AHv9zaWU58QIjPnManeENnIUFGI79DPUoDfP9dgEpAdHob7
         HlIpLk100YptDC9EeHf5zXUwZPXxVbe/DfprEBAQjQ3DUiXcrYs7pGPv0r6D7nbBpDdD
         cP/rTBVE3hqDU1SvgZn6Pj76rrNe00tDUv60+NAxjKFvKLRYF7LwLOFiQeCkq6b+ClX/
         Lo6kqRhIwyfIOVmALYj0SKoZfeqFTsgpw4jrXMnt4iLO+8WpCDV36vepgnsX4CisUJxM
         wp4IMP1ZnKGc/jw28ZTcpKvV3lsKLbitPlgT29Tfu45ScjBexZyYToWCX16GeBin8fR6
         kKmA==
X-Forwarded-Encrypted: i=1; AL+hErGvg0UpuxMgXyqXDlE6jGa0Ncto4xp1aYkQLeaSoLm8ekDWTHU+ZswtHoSmci9ZHU28HGHJx+9cQ7C1@vger.kernel.org
X-Gm-Message-State: AB4q+uFjq6FD20ft16H1JfxiyR9vbKImW9PdBdQMyjJ1053qEPa1kiJR
	bNAOBhX1mru4qwhJOtRsW3A2HrS+axnNoPD4UMll1rfmbUl3sLFCW2SCYTvqY4AJmxIRx6XiFRM
	+fJzY0p7gSVz3LheCJD3DfeixlZAwnLZJh3ujSfMzL+uokT5v8Dcib5zRmyJ4a1Hqp3Cxve/9
X-Gm-Gg: AZFdTZcziDoCdnARzyS9n4CMcl6PGuh8cNqYNrib4tQaXB3rCrwxTXPh83fPefzwBs2
	kMb2FEmax5uVmEYe8GuKEd0LPWh6vE9quVQuAnVZitqugUDQmGjWr81omDqpGsl3BSgIylZsU+9
	Y2/FWZzpFm1aY+/QWuLXiu5EvzAV1xe1zuUdBbx78lH/pBGJ5j7OADb4p+T3sjQhtscXbG91DZx
	dU8V2HAwbn6TUPgdfC9aJ/Pan5bQW+Q/FZ3R0V7SQJYX2MqplP48aENRZSv266viG2xwNL+8zL+
	DzwqQUzma9HThmQ5dQLSD1MMc0uawgyqnaJZqNllrT/hiZRlsJVCzU9OVVEluBQqFlGpZ0pTDxN
	nn3PYC6l/SoTm0EFwI0zDVFDeBIVgDEKbbTtaKUMYcwCogJW2G+3gAwL2k0OGuH55w+DX0+Ax
X-Received: by 2002:a05:6214:21aa:b0:923:c21c:5b74 with SMTP id 6a1803df08f44-923f5d18101mr120787836d6.7.1797253667126;
        Mon, 14 Dec 2026 05:07:47 -0800 (PST)
X-Received: by 2002:a05:622a:14cb:b0:536:72b4:b84a with SMTP id d75a77b69052e-55ea9d8b8e8mr131857981cf.42.1797253219097;
        Mon, 14 Dec 2026 05:00:19 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm257807075e9.2.2026.12.14.05.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:00:18 -0800 (PST)
Date: Mon, 14 Dec 2026 15:00:16 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
Cc: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
        andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 2/2] arm64: dts: qcom: hamoa-advantech-som-db5830: Enable
 eDP
Message-ID: <jcdexxbiz5ezdto2u4javgewpm7yus7gukyam3wivuic63qga2@pnef23ebte5n>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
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
In-Reply-To: <20261214-hamoa_come_edp-v1-2-a1e60279ce19@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXzc1PuAioRaVZ
 K5t+60yFZUCJBV1oMFNc3FD8/XIdh81qY205flRib4qSFVk8zS4gNdC5VPP0cbmEAS7NvgwZkwi
 SJBdk0iSQ/xsPFty5dRXLM1ERoL+i/b5YjuJzohyu6Yw/2geYD1LxJPbK/+nW4IzxKW9LXBwd77
 nDFw/BvxGsovIfjcGmDXOGAMetuzM42/9ZCO4IZiTAUqaCf4tJA8tzEhkOIgWBcGn5BNqnxmpmo
 NEN7OvsoYgL9EPj6b7D/jSE+cvp2ZzVXHXiBwgp2PwFEK2dp5Pwfn+6lkFPz3avAIgUWXxLUNB/
 oPCHCtgVCsLO0NhNm1LqPrN3LruuN5LzZfa3ESZgtUq0NOvXD/jpzkDDfQ5Q5btd98FWGCCvuyO
 ntUaeoXuujVbhy95XnEJAx5J/AkHaWSyFKbjqy0Z/esiJwoV7lsWFpQeTUNEGht+GgnTrKnYvlE
 604uLvPg9SHNfmLvQiw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXzpRUcs/x86Ka
 tvVNRi1XJ9DiUh0Ih9+hp69vyb1v+HX+DmhrVB+ro2lgliG8uMuuHc6RY5IoTwu0ZJSmQhYZOl+
 xhznltpyXnW9cPPAVo0p3j90lIfIhdk=
X-Proofpoint-ORIG-GUID: kZQ04beP1hXYzZb4LmamxeiH2qvz-R-1
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fea23 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=G49hyfSoZsOx8YbeFBUA:9 a=CjuIK1q_8ugA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: kZQ04beP1hXYzZb4LmamxeiH2qvz-R-1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140052

On 26-12-14 15:17:07, Yuanjie Yang wrote:
> The Advantech SOM-6820 routes eDP0 (EDP0_TX0/TX1 only) to a Chrontel
> CH7513 eDP-to-LVDS bridge, which feeds the LVDS port of the COMe
> connector on the SOM-DB5830 carrier board. The bridge is not described
> as a bridge node, since it is controlled over the AUX channel like an
> eDP panel and is handled by the generic edp-panel driver.
> 
> Enable the eDP0 controller and PHY, describe the panel limited to two
> lanes at up to HBR, and add the supply regulator and the PWM backlight
> used for the LVDS panel.
> 
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
