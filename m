Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222639;
	b=jiR74WyKXjbOO7CyXs8JDQQFvIw2qghwK3K3XxG1ljYZjlvQBbeTQzcREzmMOu/daiVi
	 FDG4DqyTeqrEL0Z1o+i3vTOuzg4HjlEK0WzM45W99F4gR4SZ5AATdojC18C0AXiDJBluz
	 ZWYgFDkGFzf+w3P3mdB/5gaiHbuuBCd/Y3xOLHsjvBTN4ElFZh/c4KktfSam7cAUK8e0O
	 pYpxZM3C/ilSDJnSzMUT2g8Cg9EcIHdbdjTxDNGBG6Uu5qUr+U8qmD/GYkb4b62u2gPKZ
	 yYhH+1hnq2xNIkW79i12oOC9S/3Y0Y72EnnoSp15Rkfm4o00OEO23Uk40ZFkznnPlfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
	b=gcZF9H43NCQ3TObOrgy3uFbzQe95fUnjvINoBVIQ3TY/TbzxZnB8U8+6dEF4DObOBp29
	 QlzkAnyKW1Y+kz4hArbmXQAUsLDpDKWaLqNZd5o9Qn2Iw4xIeza8rBk7EZA0mcJykfXWU
	 wj9FFwiouZGUSF8CfHRPEyjGvjFgaNtCzu2PnPYZzdHEf9R9FXj/qGBzmUosfgT0tQo8z
	 5fBuYC6cYxJuKRBOmhVu6B+XFOpxZSm9uRN54nZD+ywGJkAvpOi82opM3UQPsmb6Ics7/
	 Ww6yw6kqvQf/Qcrc9Wi2tX5F4Hvq6rvJmZnqBzAf4/gWBgQQPVwESdcepZDN40TTr3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bUXGkbjk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwEGPI9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A811B606A321
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A811B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bUXGkbjk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwEGPI9
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1WOH3980484
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:17:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fpdU6S6PJOEkYJGlSH9laCbO
	vYCWOt16RLRxlhAY3FI=; b=bUXGkbjk9e6GxZZPD7jncb+i61poekiUWnhokTD/
	jo/Z8E3mFVK10h4HiUkTVjTmZ2ZhOZ2BQ0nR/8nq5CI/x4u0Ml3UoExxs0FmcvAt
	IuWaWnb1aNqRUYXk3d5CrMWdzrt00Tsms/jjwS1bcNYieeN8ncUGYVQNWOeY6tJd
	XWReUwAHyNwkHwPJCpXHXsELD+0GOksiTa1A1IKJdWlSjPf7CFxOde8eX6EPPPRQ
	JglVPEAvSVELY50fzVVKKlKIQpMTFBVVowToGkOkx0CEE9YbRLnnyIItOrWurkGS
	o0YtUhz9MWPChQw5CGPBySv+ESw8ti64s69JJShsc1jemg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g02c6h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 18:17:17 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95275a70b81so721877485a.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 10:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222637; x=1798827437; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
        b=aGwEGPI97c9w8jdBG1g3cbyK/J3gnW2af5tU7gpfoMTKfpGdQ7+jG8iom6jG9EO2EW
         2OgvmGOdYRxbIgJ47pJ9dPZXpl0S8RzCSxdsWRge0Bbx37LVq8j9tQk+L2jcghkRwbGT
         L6ol8ubP5wLb8DxZu1ORALGz1BmdJeTSab8ux641nONDwgTYSZCakkiRdWxoSybMdVwg
         WzQ7ehuMwI0n+EecRYD6G+rgjTrhasfzuubw/cp0T5avM+CGtrlQxwINjnNjjxUxlsgW
         hLqOnGpO35oMxgQcNLhNwe9xWwZZTx3QZwHAyXauhsQATT87mCZdoKqrVrK9XXxoQy6g
         TMCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222637; x=1798827437;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
        b=ZGnNz0GG1cqIE9LSF4YjIiigKtoN8IVRrunOGN/rNzOt6eqzCEEIllaFxk4nohXuyk
         p/1agwZ7XaHDOXC07Dk7EK3BI1GM3eIR/j7i0XhyJpKmAxwIEaKnJlpLOeU/Umb8/wDR
         pmnp0DPPQLDgDc0RdspGzr2JIoEAxDhVZza4pBcOoDAofz5SCHOKwO0MHnSaMpt/xjCi
         Nm1P3brGzXORWyVlYlzyUuuivC7xB9ehu5TaG9hNfZGRW6Cploznl3yZhe5iT2yOn2Gx
         kt2K4L+4zLlbOCbh3swNXTuGWP5PCAXX097ggqAlmfYWYZuyrVo9sWkeX+6iaBcOhHV8
         PPlA==
X-Forwarded-Encrypted: i=1; AL+hErHXtaXqEBfJzyDPF84ZYjmPbNTDHjk4VWeYNONiYNGRxddvHS1gVF8ldQVOnToedXhFWnO9dcIEh9c6@vger.kernel.org
X-Gm-Message-State: AB4q+uE1ACMJ9f0qlJVciEfvMfxJ0Z756RHBIOZGJQcAzidisdKr9bqw
	JLXrvmMNIsMv6W2x/vaoDypYcsTM43sYlcwcxi8wYxmCozQXFB5nIE1BqAWoCfoy+tWsADG0t6Y
	8oRrkFk8Wqqlcdp2r+jhHmLFwvpd/0XT3m/l4hc4iCrarfn9GpHwTXZMjHjqkOgEX
X-Gm-Gg: AZFdTZcN9QkQ1ZUE/r0VfsGvTen6CoHf7rmoR+2of/Mzr3o/0yLByRw9X/CwQnQCPUU
	b3WAngo2S9tU3/I+rfQgrWwp8wuhpFAAidB0AEiePK+gHp1zRzQeoo4om8S4fJyap2NPLrUvN+8
	l6TQnbodRr/HLUecpkGw60tHbxvgsl5em6nQLpW40LU1DeDw3xh7dckiPS6am+5qocQ3neKU9ap
	jbpCYEYJ3lSkOEHADv/2lhO4fDMwFIC7kTfz0HgwEidmP3zUu0bzFwvQmLtqqs9FYEyG0y09Yrr
	/m5mxGELay+g3zd9MycPs3INuD4nurnvsg4EwpIib+f1qDWswQZSkswmDwxvKsrYYMRCu60ByPD
	VxjGhoLRc1xpO+tjWQmp/KExPUtOJYX57yUErxdNj6IHb83jLq8WlyvjlzCUNPtMsXhsI/N7fJD
	jKg9vC9hLnXdhupR9PJQfMEJnyE1WR9UhjYf6gXQ4Fs7OsQGpzIUdvV2syfRDZcM09qcVI/JVq
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id af79cd13be357-955a32ce4f5mr2343815685a.44.1798222636953;
        Fri, 25 Dec 2026 10:17:16 -0800 (PST)
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id af79cd13be357-955a32ce4f5mr2343810185a.44.1798222636480;
        Fri, 25 Dec 2026 10:17:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5af6b5226sm1930836e87.4.2026.12.25.10.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:17:14 -0800 (PST)
Date: Fri, 25 Dec 2026 20:17:12 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
Message-ID: <wlxorady6gxruwvfnbxw4qosoyuaphnjbyaprl5gtxskgsfazh@gfwiiorcj37b>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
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
In-Reply-To: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX5FIgB4PiB78d
 dSpdE4sSMIut66ycFVHjHEZG/lwM1s9MtqEnQbzrb12V2/kX877u7UdtnNyze22ok5NXyI0Eu2l
 ZJZi+t0oU0KVUHBf5nSpjdyGB1ii9B7QKCozDNVCtECSjt6u3Bc8b2Q5T6XHxVq4RHBtgYzq/gb
 hRjs1yxMutEkzYI4gKOpPorktIyt2F1Y1iUOgnuJKXwGkEYR/KErY4T0KmYyg3NI0V2Srt9ejV1
 4XFyGtW4XhQVZlLUDVSxau+y4xBmkM7NiJuMQrvmFHIgAdc2zzXoDv8uQi8GRx2zpazeEhDJ1O+
 lxv4IJPMnd2zmcw7LFGvSw580lpwri6juZyLto9H0SD44901dueWyZO1cz+D0eAQD1F/aNqtrsl
 xn6tpPJLawlWTz5W+CixRDREGfPg65Ww+2tcaKiy0GIEnYeglsN/56QlgM1sPzfCFAOrpFVisC0
 Yj804MS+xH9pXiJq4XQ==
X-Proofpoint-GUID: 2QC9gAWyqc2X61abOX6NYkPKbwSYpXph
X-Proofpoint-ORIG-GUID: 2QC9gAWyqc2X61abOX6NYkPKbwSYpXph
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2eb32d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=XvO8aFJbgqLWlLhfcPgA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX3L9ErcCgU8eF
 LLZA5QL4q7p+jj1OgSTrzi+vwryYoroag4ErQCUl3i7tVG9EsALSTdIuiYHz2hs8UqfzJcETzmt
 FXDdE4Iq9bgM2geEK2sffHp69ADXR/U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Mon, Dec 21, 2026 at 10:21:07AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> > but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> > corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> > scales the rail, the top corner can ask for more than the regulator
> > allows.
> > 
> > Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> This belongs in pro.dtsi instead

SG is another name for pro. I'll check if it should be squashed.

-- 
With best wishes
Dmitry
