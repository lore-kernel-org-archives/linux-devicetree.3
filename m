Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864002;
	b=TtCUQM5kXX5n2f0rg/GNcmbHeEchp+2eB/0x+UCYJImJUTI9jl8WyiTBR5kidJhqb51n
	 JwwPvsLQc/TALSBtWme7FNh71rbTwTTIPrQrWcNtZnSmGg/68ojHzQ/lPgGPEwbVutT0N
	 5YXvL4U6ZBS6FOxen1lS4T0IkXgWuv8KmLnh9qTvPgxTefYZiAyOgpgQ4/8CVeZxcaFgh
	 C2sRGXZEWsy1BTWUZodWwjJOF+5SyMdmI8L9fRs5pLEM9djIphbH8g3WDCrll6tJnjQkt
	 qTxgjGj3+MZxvt0wtLmaXYPkFtazUL7a9FbUdJjwYLlqWSxs7g2c23I88nvjmYv5AYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864002;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W9Zug0tX+qQi2pIwHwyVvMq3FxVK1NWR85d1KqPTWHk=;
	b=aA5FFmFl3qU+1QDIzDIFDgd23pPdZ8iC0P8FBAFcASa6VjQk/UdIfLKKOjZKPh4gz5YM
	 z6bEI5pvjeOYjKyZSF9Qf6qnYqaNU9xTzEFJuENTC+9sI2c2s5WdBn3EM3errUenxpWaU
	 kWEm7+YuERu4KLyLAz1c/uQ/x+POJn827iJAlZIlWCH5TO8fJOotaFcHyPw2Xy5ubmDM3
	 /947x0hjD7GH5z2YiABTAPMPjpvqrX8SrLHWTxeiQN9oh6fJR+yBFczzbR4WAQaUYwQ8c
	 eSu4WubXSJuOJCn8+oAfDykbKCyKB6E7wZLXFvYCJ/A5kDLNMAgR6YEH0QiYKun2n+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrHBOAZI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AH1kkW/J";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3798606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:40:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3798606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrHBOAZI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AH1kkW/J
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV1DP1289198
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:40:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=W9Zug0tX+qQi2pIwHwyVvMq3
	FxVK1NWR85d1KqPTWHk=; b=VrHBOAZIOGIxYm36CheAw+IKTAr1SnDKF+2f4+OU
	7L5fKuaaJjxaiFVSgv7SuA9b+87qk/0ZA7rW9XrY5K0g4NgLe9B8OwD6OhxsYjSh
	MOTm1pltKIoFys9wFY2Iwj/PYrZ4Wc9hg4Hnt7Qdr7icYxzQB2VdHHOrKRfCsqZJ
	uBvzF/U6FF3zh3ssq8Rclq36DdzjeEXDD01L4SV3VTUppcqy0KklaK13lVUWpy9A
	1Ua82PWYS8LzeuH+kU/s+pG5wSHhVaN9IbxkVmv9GzqNyokHCYzwC4EpiZ5KTCAC
	mjj7XSZ/jFT39LFb2DsqiaG2A4K7ZY0Z4yd7r9ke7ffwbg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx95j6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:39:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95266775625so338129085a.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797863979; x=1798468779; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W9Zug0tX+qQi2pIwHwyVvMq3FxVK1NWR85d1KqPTWHk=;
        b=AH1kkW/JzGuLWjSIGX37WeyMzZpzF7K4nKGl+zemH2sUFdxqRZQh5jHq4RsT5Jcze/
         5WSwTFSjolwyjsvFm0RzrLx7G2iYGTkLK5j9n/HfNo8MqU2AOSYZ/aeUSEYf4NM3+Me2
         Ml6Vu/43C+0hTC8/p4oHMQctijq98k6RVvPcFXfq8ikrXQ7Botq+60US517EvCHttX/l
         n+3tieHQykcOjFH49uvgHbVNy6cjp4TeTwFWCL5+1qWt0xisCbHU7rOi9JfoTBlyuhtX
         YzueQMxsw3gz0Z+SzlxYoLdJQtT6bQ+2ZgFUGJfQ/R72k8Yy8lqO0GAQVDooutVRCLPf
         MD2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863979; x=1798468779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9Zug0tX+qQi2pIwHwyVvMq3FxVK1NWR85d1KqPTWHk=;
        b=WhO1lilBQYey715S8q6t4DlHHSH1ZWRKsjTs8zCrfhDQFF48LK45rvu68aUqHaLjSh
         99zxZSNR76fnIc7mo2qZE+tytbdARl5aAy7TwJkL089nn0kBAJ1fZXsQ83iSM9rYfHMG
         9WbWM7ddxr6wMaOxBOKN/qt9/lFR/sEss5INQS9sE0C/xkZd+OsLJu9pm4NvZXPJ8IQm
         DrGYCP3dZ5bM4y26/AudzjGTvGvcyF3pRGckWJSYadyOlfYSaevQ2LBYaqxD5674uUVm
         gJ3AZhWTqBPokypxIx2qUjGbXk1b+sxeuRlouxr5P/CkFs4wGi4ZIoAzJaEmYSi3CZat
         mL3w==
X-Forwarded-Encrypted: i=1; AL+hErGEXvzv5qrwQsk0wUvAoJf17TbgCnxaUtH6sFKATC2rDsur0jnwMtC+wBZQ0Exrdff8RZ+0QHrdHf4+@vger.kernel.org
X-Gm-Message-State: AB4q+uF+qIyifUEWKegnBpq4uM97Jim95KRvSZ8Ly4JvTjxkBjsOdxac
	P36YNOiE/RsYvbfxThMyggpoq7zGLtXXXSvkDH6uVJOHuvXkuOjYhrng+rSeYEK4mjUEx3wJx3C
	Dgjj1pWB9ooj8BU1TVhEPKMZRHqp58NqAETiqOFM53QmIWpHauDjMFVscikdMryJ8
X-Gm-Gg: AZFdTZdc9pkixi0GcYEsQh8c+egYxSsWWFDZlkpb+QfNjmRFvcsBhrM9Lmen5k+w7QV
	i8k4nRVOQv/TPWzhRBEXYkvxk8jhk3LtFjpgsLjXPHVQUz6owC078GGUIhOebseUw3EQ4zgtAgS
	AD8ntwVmASiyTrQa4bOBlZ5lP2/2LnEnR0z7Gk1HoohaVclHG7l1WB+NtaZceObXA27q3okVGAS
	JS0Qgk6c02i8cfLi53E0Y8+7HnZshhoS/D0bnRM5MwxYT97mLEbNVeDcsaNCRAhU6E2orqqKg/b
	1j6fHGpWapF5bHhi4lIK8adGYwELGfB4G/D0M3Xjc8ZTaMHneJxZuIxgfVC6fq/CEZfFCubMFgP
	ONelsHa3pX4xQknHWVwSsxQ87FSN4g19VlRTgIu9zfbR68rUQ/RoJIvns43kuuhAbgGu1Z45QjS
	pyZ4pEt08IVHOn7KPIfhhDVFPe0GrrWMCCDELUdrRFdjZB7n5a3NJOqk36k9uD4h/XQXAn4GHq
X-Received: by 2002:a05:620a:3712:b0:94c:8fef:6d5b with SMTP id af79cd13be357-951dde97fb0mr1444825385a.36.1797863978812;
        Mon, 21 Dec 2026 06:39:38 -0800 (PST)
X-Received: by 2002:a05:620a:3712:b0:94c:8fef:6d5b with SMTP id af79cd13be357-951dde97fb0mr1444819685a.36.1797863978227;
        Mon, 21 Dec 2026 06:39:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8b34sm1432664e87.15.2026.12.21.06.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:39:36 -0800 (PST)
Date: Mon, 21 Dec 2026 16:39:34 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Marko <robimarko@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, ilia.lin@kernel.org,
        rafael@kernel.org, viresh.kumar@linaro.org, ulfh@kernel.org,
        lgirdwood@gmail.com, broonie@kernel.org,
        angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, Konrad Dybcio <konrad.dybcio@linaro.org>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
Message-ID: <yq3loa5seu5d7bmuykjhwwbgmm4msqyynz5vhtizeejvuefvsi@wursfkklnmst>
References: <20261201213534.343361-1-robimarko@gmail.com>
 <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
 <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
 <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
 <CAOX2RU7aPxV8zPUE3y4AVu6F5Bre0=m+ci=NtwcDbcvZJcY9YA@mail.gmail.com>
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
In-Reply-To: <CAOX2RU7aPxV8zPUE3y4AVu6F5Bre0=m+ci=NtwcDbcvZJcY9YA@mail.gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX5t/D8SqychXd
 QEwYDFBeDrZTCrrc9Kk5JvMn+SKPhGDMmiQBB75b4Xh4hCy6IyuF7tKBfm2JwU3PHCahGVACguS
 79C7FUvJp9q/UVw5ZUdptDKaz+0DPiE=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b293a3a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=KKAkSRfTAAAA:8 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=tVI0ZWmoAAAA:8
 a=pGLkceISAAAA:8 a=jTa8OTvO7E4vf_QxASsA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22 a=-BPWgnxRz2uhmvdm1NTO:22
X-Proofpoint-GUID: RsEQ_oQFUxoQh1EnbIHshUpNU0tk21pd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfXwNuzQJpNI5Cf
 PYonQCuQP74sz2UeozspdcnQaxcN60SQqX2zqC5bIDl+c7ykhPRsp3HDhS5lKtx6K3bKccIwxHX
 XIV47HnSEhxTD9W/aNJiiQXMcXV+ID8/EY7exmLcOXOw/t7BauxpSVXI7XzZntfQ+W9F1te+qas
 ZsWeBrem2/F8mnuIyS4mIou9VjklYLktE5PH+xR70RQ5TBKNAfd79Z87gIlBf6Aru6n/AkyoPE7
 7GkP1f1n4CkJMTuevMizGZTt63IuN364lznc8wwbjhrdcPNv7oeHBqNy7orcTAjfudY+rB1yQB8
 iqR4PIHsI6tyMNg8In7eDtJ+iqOyulNFqhCfnh5MSDbF7HH0nKOpAoWBgtntcmQeewr+mIV/7d0
 iFIbZUjaKt+Fws0UFp8lfcEdIwlblPPaJ+cstaZJ0020Vx2AApGn3HJpBgJi6giGnjAwiId/CLq
 8prIuGpLa8pKfaaGZEg==
X-Proofpoint-ORIG-GUID: RsEQ_oQFUxoQh1EnbIHshUpNU0tk21pd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035

On Mon, Dec 21, 2026 at 02:52:16PM +0100, Robert Marko wrote:
> On Mon, 21 Dec 2026 at 14:47, Dmitry Baryshkov
> <dmitry.baryshkov@oss.qualcomm.com> wrote:
> >
> > On Mon, Dec 21, 2026 at 01:12:10PM +0100, Robert Marko wrote:
> > > On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
> > > <konrad.dybcio@oss.qualcomm.com> wrote:
> > > >
> > > > On 12/1/26 10:34 PM, Robert Marko wrote:
> > > > > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > >
> > > > > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > > > > calibration fuses, map OPPs to voltage corners, and handle CPR
> > > > > interrupts to adjust the supply voltage. Expose the corners as power
> > > > > domain performance states for CPU frequency scaling.
> > > > >
> > > > > Keep controller and SoC parameters in descriptors, including callbacks
> > > > > for SoC-specific OPP selection and array power mux control.
> > > > >
> > > > > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > > > > Dybcio.
> > > > >
> > > > > [Konrad: rebase, a whole lot of cleanup/fixes]
> > > > > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> > > > >
> > > > > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > > > > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > > > > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > > > > ---
> > > >
> > > > Dmitry picked this up in parallel - can you rebase IPQ support atop
> > > > that?
> > >
> > > Hi, I saw the series, it should be possible to use that as a base
> > > instead, but it's going to need to wait until after Christmas.
> > > I am worried that it's going to stall again as it's quite a huge patch series.
> >
> > I need to take a look at your patches too. Maybe it would be easier to
> > land yours first.
> 
> Julius found a decent number of missing things that he fixed, I
> planned to send it as v2, but then your series was sent, so I paused
> that.
> The tree that includes these latest patches is here if you are interested:
> https://github.com/robimarko/linux/tree/qualcommax-next-20261211
> 
> It also contains IPQ6018, which was planned to be sent after IPQ8074
> CPR laid the foundation.

I'd say, please at least proceed with v2 (at least). Mention cpr34h in
the cover letter and let maintainers decide whether they prefer pulling
a smaller series or a 70-patch beast (making it to work on several
generations of the hardware and also for both GPU and CPU has its own
price). I have a few comments regarding your patches (posting after this
email).

-- 
With best wishes
Dmitry
