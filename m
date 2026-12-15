Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360120;
	b=czwZsZKG07jNyzKzsEXK182rTtcOPhiV5Ro4CX4/pO0nx22AcffWQHrycyYPLcrVNvL2
	 2a1my6O1/M+zjYjP2HhcBD/KDupT+Zdj5b55WGQlyKEbUjPI9u7jnqrGzHZJD5Sy/mgNm
	 XAWQYmY19+P5neC2iEt333xWCujelZqKz9s1OwoStcrdhB+Sw0SThZ14rCPDpsWYAqNWr
	 esInq66QpD83QgcGXbTRPEkza+zumczTE5YILRZMXQIPyCBSG3NQfUgalfwrNB3dflRx3
	 gAKZHAUjj2hJ/eXyZPggN6Nmp2+aFz6Ezyfu6uWCzoq9KAz/Ihjc21Siu071zeRsRhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360120;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
	b=n4nc22OV8F0MQM7HPSQnyHxiM2TE1v+AV+SkZERaPy8LvwR67txDkrJ+n4rrkMR6OmOh
	 QIeBnlbirIbsUY7e5AQu3rpEGvQDlONS++6qGTieSeDXjIYp6IsFFa7HhZN4ifcpit9LC
	 /TvKhin2dNtduqWy6hN9cUQCIlFgT1tAyeXY5WLshE7ys78p/jfjnYIbvaaZ2oqKi/KUn
	 l23F1tGFWroU9DPbkxZADaUVaOKvIDvmAjuq2vIp/Z7/7/myOk9S0lAvEuewxD5EK/j48
	 uhxe2ilWCKGkpuJRvqDRUaRQFKwiYYrmJE1OLbKFC9nTd6MTjrL+MSqGKLa4s/N3EVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfFABHdq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FOCtR4Hp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA22606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA22606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfFABHdq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FOCtR4Hp
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIeBI22029286
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:41:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bfXF1xB/02EqIfXeMiuhHBxZ
	6oNng22pi+FALHzePyQ=; b=lfFABHdqobdXeXmzsRd6/NpFOEP4TLdlqOwcoAZK
	qCRrT0PdxMq1sQcRdHpN9v2uIoqBqY1qHV7+JURHJaMV8G40V7XhZXeVsKcX7DYB
	H730SzIoTeIcy+C3906wbEIOqUqINylWhs5ee5ff1vxKYnBZzj+ut7MptXKYTo1G
	YioPyv34bFsQp1qwmAjNjqwdoFlaX5TNDUFnVNrdgqOMxqBH/vK09OzlzSDPQOT1
	62y8jxR1G3Fs9SppRkSsme9ReaEZ7dJKJ2YV2rhMJ9cM1cjelN8o8Uy1SMzi0pBz
	+kiGOlLa7FcHvNltzIkKciN0eV8LtrzN07kbTXKaXTkkeA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f008x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:41:59 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55f803d850aso17344281cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360119; x=1797964919; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
        b=FOCtR4HpP6JtkIswDv/klJgLYtsSoeagMzjMNPfQC4OtuOzEBopD2ufX7LYhGOJdbI
         xcT0NEqx66ujr3yu7fSwz+dJz3Cy6VlFNslm1zeKfvHzlJCZA0LZBlx/jdkhwqDRmL6q
         nu58iy52s2YoQbFXwRT83KzkVpkoWIA7HkbA1/EV7yYRWdzCDA+jH2u4NZd8v2T04vTM
         91YUz5yNslGs85r8540l66la16b286bO5/XdulHLQ59EiKv9GNzMNzqkLteeLra+pabc
         +s969BP3uoRG3kowbQWqJaHf8/OhGaQ6rhNgpmtMHHo4J3B8a28K0joI6beLSBnklta8
         trBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360119; x=1797964919;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
        b=eYeF1y7Bqb4m/RuY5qX3TqiaQ94V2TYT4TXlHAmyRWGCEl2mh7f9sW9135lB/IZm44
         JJ9T82lgEiPgKfD0tKYoakEDKJ3rfATCjwSu3Xg9AIOuXjpL7QX8gbM8RIX0oLW1VpT/
         r19pGR9ZPUwiIJ2IDCLte9X53hEyq5G3HrWgP+V9Zc+okXTIcWFe7zUx7clJ5LDBEkIE
         vgjBQbhAM4APZ9MnG0wcRa6aH5qatTYruTYtVF+hojEClThknusKyd7QcEjnYSHthYO3
         6tAZmnqr1qQdzMX7o9lnNEwEKEuPIQFtPlaHO3JeDCUIeErxbdrU/7aRoiGsQM+gj9g+
         Gbzg==
X-Forwarded-Encrypted: i=1; AL+hErFkYNnufC/PFahHQmM27cdsbU9ghC7VmCOrB7UsFMkphS5qUvao933lX/HvBBYYWZ4Zr0o2911PHOhA@vger.kernel.org
X-Gm-Message-State: AB4q+uELcLdU86y4PnOmuUYJ0YHLw4ETTyDiRSXOEkqbLNhUkjeKyzcx
	VH7fOT+yeFqYwQYOXnlygjBnGhqxL+D8idT3Nj5VoBireXdV2g9Z4C6y7PptL1ewVImpT5B3/ni
	FBJmr1gTjIZRVSOHeQEmjBI//B+tt0kekBb5jIEOjjRDT19EK7zzUpZUZm3uPTVxi
X-Gm-Gg: AZFdTZcfgLUGqnU230NKjX25zyprt9PwV0ooB7mpG+3QbOYAfOLE0rqW0z+cVmgL/dh
	dipb9wsx21elLcgS0EsFZ07E81fQiuQlpJYmktbRKxrnP43rn45TMR1NnH7d7wxy5yfPcD4dZwy
	fDO5IQwxv+mywPTVGmnzVpfHXeihpSzQoWv47weOfuIlOhZVmMhfQUQX6yR2nSsOCg+5R1UOkL3
	AmNgRA0KE6lhUaAM/Z4O0JlJjfiJRqDDWcndFBlKfw/WXs3oKwffZ5LdHMpkwBaxUUwQ5Axi/Rk
	Ruyx522CocTPKTAKIdI7TKX2Dvu9K7PDjZYa6Tzl2DvfxkbJCpvXYTppxrnSA0gYvoFCwJ6OHz6
	9TmosfeRgQD8FvcEZJ9FFGj8hhPyrkvGoRMv/c7IgzdCKbFZqFh47gtMk81vRu29oRF/8B4G/1D
	XmZwGqjxPxxZa+UrdJhumf+G3wzTX0Gwvx+wugES8kH4BG8FrwRFKqDR03Bse63m+GSeSoQINx
X-Received: by 2002:a05:622b:183:b0:55c:5ebd:881e with SMTP id d75a77b69052e-5603dd8d500mr3079891cf.21.1797360117935;
        Tue, 15 Dec 2026 10:41:57 -0800 (PST)
X-Received: by 2002:a05:622b:183:b0:55c:5ebd:881e with SMTP id d75a77b69052e-5603dd8d500mr3079591cf.21.1797360117368;
        Tue, 15 Dec 2026 10:41:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm640091e87.78.2026.12.15.10.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:41:56 -0800 (PST)
Date: Tue, 15 Dec 2026 20:41:54 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Peter Chen <peter.chen@kernel.org>,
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
Message-ID: <7wrms5nfqbelrtldn2gl4gpuwymqbjhsffqaauzjocudks5l45@kakews54knbk>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-6-e5f93ea76ffa@oss.qualcomm.com>
 <c72378dd-edde-49c9-833f-d107f6573989@oss.qualcomm.com>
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
In-Reply-To: <c72378dd-edde-49c9-833f-d107f6573989@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: qcDU1NDHX6qNOCkx8GhLVA_sc5Ia-W8n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXzeKicGhSHZV4
 +7znvt2s4bUEafeTU49nrPM+AQA9p7p2tu3e8XjTmkUki+v25UqebyGmDMSOlxISOm8+zp60imA
 HnUMxeCMoN5Y8ykcHAK9gXMvTHo4qQdHUQS5MfBmFtNSBQukky30WKmr1l3lxw6+caamlXked62
 XGT6kW/Xo/z+x8c4nDPVVHZSvx/3lVx1PzpZIuXeEnmV63xeNHRXU/imW97GbUukWLilLN4yNhY
 XKmtAawu5iQOUxuIYGG2s3GHbXjq2/X9TrSzLW5uDuyWiuXNI4TxGO4TWiNu1i27z6xdjASo8ux
 Wz28Bi1Zap34re5V0d+CNEz6LryC7/lAs+FLlMiPQVOwt8bwvHzKZkQOzIBKde9ZIzcaTmxC5AN
 hABrD99XVNYyg6l3ISQoRJrnhYdv+pdAfaA7Ef9414dJjt7JMFfeQ6nOny1LYysKXxI6Rlw2BiU
 p76exYW02keABloWScA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXyOazhd3LqtcS
 SuzzFrUmwnvHwA26antv+mesNFqrTCLTYaW2js3eOZ7tyqfPo0kcIi27H2VohJGhOrGnwHQfbew
 /83GgVdRQJtCPEckoch5jM/dG09YZvQ=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b2189f7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=JfrnYn6hAAAA:8
 a=EUspDBNiAAAA:8 a=hdWFvRFsCkmbXaADS14A:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: qcDU1NDHX6qNOCkx8GhLVA_sc5Ia-W8n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 12:02:14PM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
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
> > 
> > Pin the glue runtime-active so the domain stays powered for the
> > lifetime of the controller. Proper low-power handling can later be
> > built on the child's runtime PM together with the HSIC wakeup
> > interrupt.
> > 
> > Fixes: 2d0cdcc5a0e4 ("USB: gadget: Implement runtime PM for MSM bus glue driver")
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> FWIW downstream seems to implement "real" runpm, so perhaps your
> agent can have some fun with that

Yes, and it's a separate piece of work. It needs low-power handling for
the PHYs, the HSIC wakeup interrupt and restoring the controller after
the GDSC is turned off, for both the OTG and the HSIC instances. v2
keeps the usage count and the commit message explains why; runtime PM
will come as a separate series.

> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Konrad
> 
> -- 
> linux-phy mailing list
> linux-phy@lists.infradead.org
> https://lists.infradead.org/mailman/listinfo/linux-phy

-- 
With best wishes
Dmitry
