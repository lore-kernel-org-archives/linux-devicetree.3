Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045292;
	b=riio4a8uJOW4wipir0Bv6hl+r43A+5DDbAlLXZsGxpd3DYVnp529iKAcTgNEOPgfRisK
	 pIaZaygUJYbBvhHuYo5UeAq1dzgaJ071ugcEmu0lk+dlj0W/HTBS17ffqB5y+IuwHxFIy
	 kX8pOTY6p9ebPDkwPSTutv1wLGIR3TFRuqTTGKshruaAwzM4Re7RgvtfMAmuaga31AS2s
	 lon3ocStx/adS2xt0AuYuapV4zbCT5i7g1Lh3j3veYHokKvkqgjRxXvdkSZc3Tu3mnWrG
	 E8VGCblw+pMgPmabOCuwsdM3Ec/1gfaM1uDBNeQ+RujxcoCyvYAe6HKBI6hxl9Rhoqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
	b=KnF2+jD/1/nWn0P3eAf51QBYx7ZxojC4lnk982lTlO08yWBZgzuy4ZbzjOHMrDvaBAF+
	 ms+phpNyXVTh7KmiA49HTbbCVUYyiFRlp5LAPNtzo2oAAhlCZ0UmuQ9JzavoSyXy2cDTU
	 PsN1TBiNiiA14Wu/0KYPwiyRBcedfjA4FOxLKzhH2oSGLGrIRonFQV5/njQ4LuAvgXO1I
	 /DKjjK/BIpa/O6zevrGMV29qNWI4Q0iPVFEkq1Fb39b1NdrdYQnID8toawjrh3NjnWGTZ
	 B3RarKOg0ACQ7oBX9ovea99nqyufejD8A5SQdkajWuR2AkqeDaQBvnKqvtEQyT65M0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqaZoDwP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YVKY+WmE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED7D606A32E
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED7D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UqaZoDwP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YVKY+WmE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Twa3501138
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:28:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=; b=UqaZoDwPI+NkjBGe
	GAtn7eyEdTe/T+ZO9OfwE4ZuiZq1xkWPIZh2TwVfv3ulTgHuaFbnrqKf9EJiDaCX
	fs+wU6IEtt1Un8ak1umkXSjsoz6JWS6+VjG8XIz2DYm/UcHZLcdD+s2xXmzg90l/
	eb2rwLJVzbccHUSEG6Otv49cBJHMVhkDC/rNw/WCmpEROZhzwfCE99teTOSkTuww
	kWvFpJD9nqU1Vt3x0nGoMx+cRQcvpl7T7j/MbIMyTnK7d5AbisYRgcCC77+N/sMa
	frPBuiphhgH7G/YMIjx3AgTHLx8nGo8xfYEKqoeOTwN/hqFihnsgUxH2mH9mfX9W
	9vn7RA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qphv8w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:28:10 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0651873abso79668715ad.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:28:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045290; cv=none;
        d=google.com; s=arc-20260327;
        b=IYmOWgmWiAg015C1+2XbeiQsI4XaGPh1Dk4W2U++0wk06f8ysetnRE0K8YdMqyg8SG
         sdW4L5vxAcyjJaj1Z38gmeeI4IucrR2tm3w5sVnNtgbiAb1CEdLt5hzlJ7WTvq5GVaMB
         8H/afozAjbW++g77KTbgVHgDYO1grfm2euBtoy6uZueqM7aSiBMStx4/W38OuXWNo456
         Yt71Q6IKNC3oxVBTl4+agU/uT68AkbzzdmdlmGJ0w6a0ooADZDUl/6UdmLPsYQ4G4Z2n
         Y3yXz6g4RKZqkE8ELn6SWgJkkHDjJq9I0iDgq9UJayc9r24GEMOjAWjKLjvkvE461t7Z
         mdjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        fh=iL6pGBc7ZYjqM2tkr+Vayt1raiEcKI0KZcgJdHTLNiQ=;
        b=I3DwknYqrcPyLcHi8DBZVrS+ZZj++R2caVV7YLt2V8Kn/cYw+YheFFrCaVNrjSEp0/
         Wa0zQiunh8/ee3ZeXbKPYAeSqNUeO4l2aWVWZJ6qXbLFXsTwLZ0i+PiTqFqJFRcd0im5
         eMZlA9pw3qjER5J3JCRWAREFF+bBYkogyGGGmTuQO8JR+Biqo5rJFc0ZT3Qf/Txdmh2e
         hcEMUPEJgbVfw4CfYS58Zos8ZhT3C73rvOFktiS0JB5WNiwjrrvX2F1/88xjkK0uJu0o
         GiCrij08qf0vM1yc9UQZyo4+FV1vC+deuQgXKIOTWgn1QT70klikgL28D//XUNZybnPK
         bF1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045290; x=1796650090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        b=YVKY+WmEi0PK7dO9DhODizQup+agETCKLaxmv1BfbGqNADu1reC9nKH6jPpqSmEXZV
         /kXih27M0nG322mbnL1acPuLxKVp9E+S83Iq5/Aj/SEAAC3Y/iyeZ6b+VnTEu0s1DPL6
         IPNbMRnPphNV7W3NGGuFTuIE9MDD0hfPu3QCkdWboshjyUzy11sEkZT3MSxt/84sa3Z7
         VShwFzzIR9Vc6HI9TPqze9sr67AZaKFZEV01DFUuROdHG67Y8LB0ZNU+9btiLKN6Ln3t
         MgGEAbLhbNlpCurrg/1k7vvE989Awwe/HqXWcnD7edDeiG6+pJ1C9q6cz2RsJZUSmqed
         qFdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045290; x=1796650090;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+6ha/shx+bq+V/X0ueDhThh8IRVpwHaS4+K+M5ZFsg=;
        b=wH7H1GOIksfMg9DLy32iuPaiaoOj5HrdvTmD+GH2y3DNfw3ZgaWGzQ5LcRAO5oVoot
         qw8UxMyWQIASXl0lfuDtGE2KMVcPlha5SsUyD4j31xboJ6ciA9YK8jrsXBoswmumnWRk
         KhxiPvBfo4guJWkBoJTzkhLuEaQKjd8hDajyusJ/0ajGHMnM2WT/I/rGX9mRbIq14D+Q
         t8aG4MGCF3QUZ9usUynjkKaquSD3K8WIfBJcoLGaxcD4YRNswcWU5zmi5PFbC3S5hVLi
         RwfiUc2ts3kmcH1WdXoJFCfOHhmXVbORtkdt4KrJu2mxNAX9REfaX1KINoshT0ikW8Bu
         w9kg==
X-Forwarded-Encrypted: i=1; AL+hErHXBO2Je0q/KxEKkttz34hte4Q03+Qe5cpQsUdEtf9sUNwYF/lgBFo4unH14l6TEECBzsh7qbxaYFNq@vger.kernel.org
X-Gm-Message-State: APuU4Z8+XGEX7RHo3grY3rviDlvDLPYz6RinHdbZA0quR4WXcTwplRDk
	zfnEahNPkV9Bedh2C7R+0J0i/8r2PXH1d3GizgVlN1YWEK0JZvsMVDrJYeDPkiSH7UoH+5p/Zxi
	7cyrvXqEtpNsjk3970E1ROa7tE85hluf7pnprRT0Ub1KgOo1SO8ridJ+NLgKVLamj6I10s0OOfO
	hlGhEAvD0R762LDtF1nPE5eelMWTM8SYvzCiMS7so=
X-Gm-Gg: AZFdTZdiqVDB9Y8oBAzDJpRhp/SCyJhfCXccyDSEV3F1D6VWT1j+opepnBQZzgEx/Fw
	xezoLzHcR34L4Wy8TS9OgobLlauooHrt05OD/iTYCKP1WQh6V4FARQ64BBvEOkCK6Rw2ci/QgeB
	Vm8nPFi2XTkOzV/qjEbNkvs6VveG0WiTcm/8KzEBDWhixpsNftD3jsAWyHuw==
X-Received: by 2002:a17:902:dac6:b0:2e9:5eee:e085 with SMTP id d9443c01a7336-2f03f1d85b1mr263322675ad.19.1796045289474;
        Mon, 30 Nov 2026 05:28:09 -0800 (PST)
X-Received: by 2002:a17:902:dac6:b0:2e9:5eee:e085 with SMTP id
 d9443c01a7336-2f03f1d85b1mr263322305ad.19.1796045289019; Mon, 30 Nov 2026
 05:28:09 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
In-Reply-To: <20261113-enable-ice-clock-scaling-v13-0-258dc817bd63@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:27:57 +0100
X-Gm-Features: Aa3M54rbjHRA3Zhv2lyZgZSAzQxWigl1IktSKQF1xsI6SrheioVnl0SoQXLCtt4
Message-ID: <CAPx+jO9JyL1cgy3Qr8svAq2BzqaSH_k4VCB8QZxEyObGiFW9Vg@mail.gmail.com>
Subject: Re: [PATCH v13 0/6] Enable ICE clock scaling
To: Abhinaba Rakshit <abhinaba.rakshit@oss.qualcomm.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>, Ulf Hansson <ulfh@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-scsi@vger.kernel.org,
        linux-mmc@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: d0fd0sHS7h6rlk4s0O_FGcFUVvywUaqG
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d79ea cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=gsPOF1JfWhTwtCD-0pQA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX0MN31ZXgZapq
 VeXZ/RH5IGpgm52PW/UAoAxhUebvVo7+4ZDwmOacOw/DtU4qvrpTlrAS8wdaudnQzdgmbeb5rpW
 MJYHvwkqeJeAR/81Xxv8awKIQEGKzqY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXzJVljkIcg42N
 pJKDJsxDQ6kxxKLJTcnN2vcfWQT2cPvynGAGAKW2O8StDjspRBVCiTcPKa90kb4g08uI3dkRmkd
 OIO2zgSHSdpRyJgsWF9o/MrUaERuAPgw21kd7ob+Bz/LRVXjDG7hWBXMOU3WNyII2LXnuoRkAWN
 EVFzSTu6ZmnVOgPtQPBoRCyNrlIgIMEtdRMhXx35Ev6D0FJGMCl1KrlaGPu5YE25ku75O3V7QjU
 R8Nc3ibqDrSJDo+mfx0a6r+mEkinjMxvgOJW/g0NheexZuTsZDcUnGAfNxxNEsGVh9hApGpcbK1
 l5w1Eza5OO10UAwSjeGxOtitbsDrjMtnMwKEDjxcGi34nmExsbh7l70Ir0K3YdlSpjVksBhRPnz
 sPNcMyGU9aRb2/TeLCH1f3lDbK/sr4dAKP2O4FbpGljeR1sse4v/bYUWr3C2/YYAA+YHYls2Ozt
 /gZWNn27w76ynGvMuGw==
X-Proofpoint-GUID: d0fd0sHS7h6rlk4s0O_FGcFUVvywUaqG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On Thu, Nov 12, 2026 at 11:39=E2=80=AFPM Abhinaba Rakshit
<abhinaba.rakshit@oss.qualcomm.com> wrote:
>
> Introduce support for dynamic clock scaling of the ICE (Inline Crypto Eng=
ine)
> using the OPP framework. During ICE device probe, the driver now attempts=
 to
> parse an optional OPP table from the ICE-specific device tree node for
> DVFS-aware operations. API qcom_ice_scale_clk is exposed by ICE driver
> and is invoked by UFS host controller driver in response to clock scaling
> requests, ensuring coordination between ICE and host controller.

Okay, so I had a closer look at this and I think a better way forward
is to start by adding support for runtime PM for ICE. Then we can add
OPP support for ICE on top.

To implement runtime PM support for ICE, I suggest during the probe of
the sdhci-msm driver when it calls devm_of_qcom_ice_get() we should
hook up a device link from the consumer (sdhci-msm) to the supplier
(ice). In this way, there is no need for the explicit calls to
qcom_ice_suspend|resume() from the sdhci-msm driver, but instead that
will be handled through the runtime PM core.

I believe I raised a concern at v12 as well, that the $subject series
are not releasing the OPP vote for ICE beyond probing of sdhci-msm.
The OPP vote is kept forever, which I assume is not really the intent.

By adding the runtime PM support for ICE, it enables the PM domain
(genpd) to manage the save/restore of the OPP votes at runtime
suspend/resume, see genpd_drop|restore_performance_state().

>
> For MMC controllers that do not support clock scaling, the ICE clock freq=
uency
> is kept aligned with the MMC controller=E2=80=99s clock rate (TURBO) to e=
nsure
> consistent operation.
>
> Dynamic clock scaling based on OPP tables enables better power-performanc=
e
> trade-offs. By adjusting ICE clock frequencies according to workload and =
power
> constraints, the system can achieve higher throughput when needed and
> reduce power consumption during idle or low-load conditions.
>
> The OPP table remains optional, absence of the table will not cause
> probe failure. However, in the absence of an OPP table, ICE clocks will
> remain at their default rates, which may limit performance under
> high-load scenarios or prevent performance optimizations during idle peri=
ods.
>

[...]

Kind regards
Uffe
