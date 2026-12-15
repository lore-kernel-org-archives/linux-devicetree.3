Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359909;
	b=Wh72zA4s8gH3fDv059Tsm10yL1wmOiS5UNyM+RixzAUyD4gwr7GVZfCUal+SOxjIGRve
	 R4chNO/izFTX1k0qmsmRL4uyyf7nN3VDnitVEuZjWBuPezdx1rfQRQZbzzZAH/hDmMBDe
	 dEyvQVVdtq1D9hCZ0WnMjk23e5c30QRYTeZvj/NuaBbZepm7pBlcdMPtg0ktOOmtc6WaV
	 AJuO1dyF4Jm2BqbzddzUNkrUoqyOIJ5eclGHDzHQU/+phad1wER3BleAqiaj8Hx2pzd3R
	 WXPvuJvscC06OUetawmMjm60LYIGlwR1OfHDwoFqDqCZ1GwA4H5aanTNT4YmL5hr5iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359909;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p/9LgqH0tfYtTUiAnP3HAmORx2UqPhGxgjqpYJ2q3tI=;
	b=a5mA7RobxPlIq0/udh10Xh27fmXMREFr4B6BSaQ2cyaBHd2G3AJK3/SrBZJoqngOLee3
	 CNFtT+PL/10e1fJfGBUQKAKzUMSz40v+9wODvc67OJnbAfkrt9evzoQlPkc+K3jOlTLIH
	 +ZElWxQECutZdhBa9xCiLAHqlsbve5xFEWuYdsxIl4fp9iYgaATMtLuwUGMWdWAG6DS1m
	 XEl3JpcRtRSGwaF1hTwJ1OtqNt+6l488jCQ7oQugE97B7iXD99xnciE8ItSAi+oShWsQi
	 /jGgKK1eSwAYnUjz50lmPY3Bh7u9+3aN9w14Z9BVQPuPsplBXhozlZluGFK8+4f6Kbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L48W2oPL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFqqOlDf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4445606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4445606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L48W2oPL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AFqqOlDf
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwUuX604348
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:38:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=p/9LgqH0tfYtTUiAnP3HAmOR
	x2UqPhGxgjqpYJ2q3tI=; b=L48W2oPLLuO676evOL6/IFNQXdqm780UyHh4TgDa
	ovEcy1ORNi6lnNop6AuPayrJbHcyHXQM46x/yfsE2/wYtozUXok34FLEyLdEDqZ+
	DMY9HCGCipaoNlfPdnAHBhG17YGrWl6SNDekGxabnI2/Pp44shf+6+VZ2EPM8eUS
	S2Jnef7wUGo7N5boXMJ+dOx80Z/okqYyYX8xaQs5+GXjPL2GhOuFxVbrk2FxQesr
	IgGcnIu0bH3kL5tTYzfkzngyFweYjz3kAaoFGNHAjrcckyvdoXsBd614GUxjaz2y
	BvVrL5CmKO2q+zkioiD4wjc35th/B+L0gtbLRWo3VrlW1w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd53up0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:38:27 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eda8eedfeso14076121cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359907; x=1797964707; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p/9LgqH0tfYtTUiAnP3HAmORx2UqPhGxgjqpYJ2q3tI=;
        b=AFqqOlDfzLSbTH+TNLLTFsbzpCA59Y4XCmr+xWeiFwpZOPt26Mh4srYPff3ESArSo6
         6oUKU5c4ulxP5pOw+0Y1EqLkLxE8tjDQZDs69tFVORwuNH8n+lJYn/awi9sn7TSSgTFC
         yi7MzqVpjshGoMS2OyIm5vPAyVIu3pOWYeyU+nNo7/arkXZ/xjTsH20Lw72sZ25Zj8sh
         Mykl4vf6rhIOiQkIFMzKg3lTk8rgaAPC2vuG2FXi6kOixdIn2GlYg5sNW8D/i2L2F44D
         jHfRbsop8HIcoks9d6V0NbYaAnUDgFn1n6Weh08omG4Th9J7EV+jEX43NQnlhsDjTiQx
         NWwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359907; x=1797964707;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p/9LgqH0tfYtTUiAnP3HAmORx2UqPhGxgjqpYJ2q3tI=;
        b=MlqvREG0dBjuG1M3JsWF4LdCJflDuj68TVNtO9nZWcd237smSY0ohmMQ9LvfEAZbw+
         7i+zOkiY2X9b1DdQvrsH1ovF/XkXUPv3Hz+s+PzSBLFEwtxdbjCbr9RedlMqMQF6lOFx
         gy9UkMcASZiLcOmx2J9Y+dQpIyAiel/N7w+XudW5+2/zL1USYzPHBmx5uT7/EzTyMsBe
         jhZhSyRmerYA0JkcRqnrJBF4YnpAm7DE493/PF2/yIS5cP6eNl4QnoxIPZ6il9md4Qp2
         f3rZPb4preLaA8zqwq+hDeTmpLac51ooOUbeWOdSO55j7wKaMKRPzpAT9iKV8CVbf2n6
         NG+A==
X-Forwarded-Encrypted: i=1; AL+hErGr28lGrK38gxTiyFWsuyIJ5zfFQ/Bg29pqoCS9RmSUf6mI5WomGU6zclv1zlPmVphuM/qJWXbr/AQn@vger.kernel.org
X-Gm-Message-State: AB4q+uFPFGtq9xehtep/K8n+SspGZmwCGpF7jTTyX4n/yKUPTJjCBuo2
	J1jz9F6Wd+fWnEnTbOLCHBVVxqWxyVEE1e9MXbJnkUmlV2LKb9xIALeVs/33btvr3Jj15UUml/d
	npIaU+ZZCGVXihKuZx469vaV3mDzOBA8mPpDENmWw1+4OtyhKKQjnNqpFkKP0TTUI
X-Gm-Gg: AZFdTZeWUuOgYQh0JJ6fWONqp2tbVzyvqXzNVvDeff7nF9iRFCUJ1QWnOWMhva8lt/J
	VNe9uP8POiDL7D2yVlJrvu3WnoRkF9i1IOyM2fXchSPW7DjKiVbkRZcgcnHPBcoV6jWrEOd4g6Q
	6tIA/yn3I23jSnboYr5RyEyLJwNh82pNaPN9LqPkbSKMcIUXi4qAEIATxBcoxZasiHyqCNEJwUe
	M3yT23BKyIXU6wo0FbI7eIU8/HpKTotNorht/g+8O/IGVtFCKZpskGjYRJZqgadmgpwBoMD9PPe
	OG5JLi1VXOSWe8Y4IF5RNJdImnNL1wLu9IQieu4fnsp3sPrzjyS5/PmxHX6In6Ftn3M2CQH7Jln
	5Iwo6K/31bP+EiHvQ/IOGfLHMGM2c95KkTamCZ4XhNqfUDT55k3N5kWHuwOrg9wK7HdX2lBwkis
	axBBogvN0EW1a+YDETnIr97X0qOgPlNFzpnwCn7R4k5QaWWWLJythXb5MNa7jDgQ3GwFtINDqw
X-Received: by 2002:a05:622a:4d8b:b0:532:9282:ea51 with SMTP id d75a77b69052e-5603dcc2f16mr5612631cf.38.1797359907112;
        Tue, 15 Dec 2026 10:38:27 -0800 (PST)
X-Received: by 2002:a05:622a:4d8b:b0:532:9282:ea51 with SMTP id d75a77b69052e-5603dcc2f16mr5611851cf.38.1797359906546;
        Tue, 15 Dec 2026 10:38:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8daa2e4c3sm6377831fa.29.2026.12.15.10.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:38:25 -0800 (PST)
Date: Tue, 15 Dec 2026 20:38:22 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Peter Chen <peter.chen@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 06/10] usb: chipidea: msm: keep the glue device
 runtime-active
Message-ID: <zb2y3vmvfntrsa7smzgsvxvfl62kyly6gjurrgjmvbgtuu4jmh@3prncemtusnx>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-6-e5f93ea76ffa@oss.qualcomm.com>
 <aoVQoYDWZ-w6PUJr@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <aoVQoYDWZ-w6PUJr@hu-petche-lv.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b218923 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=hdWFvRFsCkmbXaADS14A:9
 a=CjuIK1q_8ugA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXxIr+MfLpG72Q
 I+FYNQ+INKtKgZSK8EwNq2/IDUBP2Xb+TWIXBYuhX5kzrKTT5uunXWkULA5NKRWiW7oo0C5Zdvy
 rMCB6pOsEgbkVXtAnPMSD0E7ypsHUFDKtoUrfxd73h4hQqOIKATsw8Q2t0hr3lbY3vOThqhRrR0
 KsMrHJcOitpzTWIySWxp6xVhU/puH76CvLWh+1MeVLukBM4t+y3nLoIe0EAX0q0dLpE5b8pkrLX
 srtNmqMyTHhH6icqpUzTyxUNj4c3GNtmIL6wemnCCbI/9g6oKxSVSyN0oaaEdqludKzzNclQ+Aw
 HI6DIw07vFkUoYrwcGgdGq5oaOG1fgB7t3VOyRV11fYkBbncCYK/fO0+gJTcXRU//quKv1ecwbj
 BueNTfd34uoU6NOI2nBGC0BpXm9yBI9fDVnNYg4nKw/mtpCQh8z7rDR3HgdwAEh7MXsPEbit6F5
 2jgB7BGKXnehMtvhYAw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX/spPShu1hUrn
 FVuEAvMcr+TfXSm5/mdGTzmZwhY0IzQRmJScfa0QAqm/7fGRXYtfi73MMTTcOtAJHaCQtct1B6j
 sYs+iSI8yl2SLwJCpZavAm5YP3ITvF4=
X-Proofpoint-ORIG-GUID: cEhbzjiUXDbnGZmVpb5cdUd56CLFD4QT
X-Proofpoint-GUID: cEhbzjiUXDbnGZmVpb5cdUd56CLFD4QT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:43:45PM -0700, Peter Chen wrote:
> On 26-08-10 18:42:10, Dmitry Baryshkov wrote:
> > The msm chipidea glue enables runtime PM with pm_runtime_no_callbacks()
> > and nothing pinning it active. Right after a successful probe the
> > driver core's pm_request_idle() runtime-suspends the glue (the ci core
> > child has runtime PM disabled, so it does not hold its parent), and
> > when the glue sits in a power domain - the HSIC instances live in the
> > USB_HS_HSIC GDSC on msm8974 - genpd then powers the domain off
> > underneath the running controller. The EHCI register file reads back
> > zeroes, an onboard hub's connect is never seen, and subsequent bus
> > accesses into the unpowered block wedge the interconnect, eventually
> > taking the whole SoC down.
> 
> If you want runtime-pm support, you may set flag CI_HDRC_SUPPORTS_RUNTIME_PM,
> The USB core (EHCI) would resume the controller (CI core).

I'd prefer to keep the runtime PM as a followup, as it might affect
other Qualcommm devices. I'll just make it hold the runtime PM usage
count.

> 
> > 
> > Pin the glue runtime-active so the domain stays powered for the
> > lifetime of the controller. Proper low-power handling can later be
> > built on the child's runtime PM together with the HSIC wakeup
> > interrupt.
> 
> If you would need HSIC wakeup interrupt, the CI MSM should support
> runtime PM per my understanding.

-- 
With best wishes
Dmitry
