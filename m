Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582612;
	b=PAp7E4wmTY1Q78sdcyUQNwKSXzU8kfK8mv4YbGTQwx/TuhgDuNVjz1ue2P6nfsDVF0+5
	 r33f5oYl5UVT83X2qSsG648O47ejUmN87hW75A0qgpBYbCjg+pTN+cve2ryKOUJxDOTrl
	 wD/LhMLGiR8n7UfY3s1dFcebEkfLpmyWaVClR7370qcIgvLmGMPS9pepTaUXaTeq1uFsu
	 HKa+zMltue6yKdltH7XfUlmsHkOqjIAk1667zlpJ7dXQaFOrdWzm+DiYofDrwutAb6pww
	 f79OSQvyvOjk/NO4cUZUybTcgBcoftghDLoz/ufO4pzOkBplItNBkXeQddpo5BuUBQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HCz0GP0Rk8fWFDheB8m1Ng/4wnV1AepDnQd5YszUQPE=;
	b=IHqkF0HniakB2VYTwRgqLG4LISC4JFJoBB8GUtTmQKsNp5+jUk0qSalR9/uilLHFqkl5
	 iveJW818Nc/mNU9ai6SXb5lPdibFF6tDsrWz8oR4y2x3ywSbWVrPYaPddchQCcOPk+xwf
	 cH30v0nRo7vN1zG2ZB4xfzM8Q6//Gxa/WaVH2wF/wYLz8W4N1dQNDQ82j84zjdWkZYem9
	 489YBPHPt/K2DdRdNwBeXWumJ5217Crbo44H0aa0zlVarF2g89eqUYnNFsi9XLsNO0OHf
	 aU3uuH8YU0drYO8C5TCRnbCYp75P4RjM/2yZPPq7eahsJvqohxVyd8wiygtWgxQlzTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpXgNiZI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpm5sapu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B79606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B79606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpXgNiZI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hpm5sapu
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QgAd1841010
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:30:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HCz0GP0Rk8fWFDheB8m1Ng/4
	wnV1AepDnQd5YszUQPE=; b=bpXgNiZIjeTY5LzuEMdrRxvZc/XkKengX6hZLbWC
	BmRWGTYnE06ui3ezLIoESYkm2M4dmIRcK7kaqCFI2pF5vIoYCrYPWDixhqaRiSt3
	DDUU3RoKTTeMabGSN+W0CdqL7+a2F+8U5ixBWSPyoJH9IU2EsNrfzeqR3R/oUGmg
	v4Nl7HYetzDQltc/OfdXSVAvH07CwUaD1hydSoLTnZVH5OjXFlVoCikTQsT/0Ub5
	7LD/VNuUp0i6IclAkSB8S5V3qhcRl6AvfqU9yQ/H96DxpaPO0M7jK8FP2YUZCMQ4
	3O5DeJDPTQO6RB2DUX69SMFIL1JtVTk62PoIgkpI9clYpQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1nb7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:30:11 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a37bdbae0so359781885a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582610; x=1798187410; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HCz0GP0Rk8fWFDheB8m1Ng/4wnV1AepDnQd5YszUQPE=;
        b=hpm5sapuyCnqEC3daf3DDIG+Y9ypszFioiwubQgQinm23HqPH7lFJkg4XpIOkhHDMf
         uGoGL2VVuTCyeuI3HmxAAsCOk60wPCdUP+rChb0rOC23w+HbAMmfWQcAYevDoCwFhzHb
         LQFXl1Tl8xBrCcu6U22QAy09jU0sX20GcpPPNxdGsUslNEHQ3KsSuxbTPpTDA8sLQCf0
         KpV9JudzsrCbfb5gkbvQ524H1w1bn4AL8Y2jx/O6zym2A/P4ZiHyMfELcjsSbjsjJd23
         R6/x/hpfh8dGlyq2Mcu0kTxHIlsJsWpfzIoDa9NRjyi9MtMjlVaMaNCNhR3L8quSuzIh
         7gqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582610; x=1798187410;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HCz0GP0Rk8fWFDheB8m1Ng/4wnV1AepDnQd5YszUQPE=;
        b=abV4SnrMYb8lfqlaik48Z6eDMCcqMTc/VUDVAQmqxP3uE4AXl/IG4uNdXS7UsbwlpB
         nVFuARODSpGOgHgrcIAWPTZT2nbUOKgVqTVMaJhzrzW6scbb5d5EVUrudnXG5UMX8ucg
         jKZ3dOJOodUYGcMAHiJGhNPTADI7up9fjo8a1ob11orkh+ZATGXAQXpiGTg3zN6N4ZGg
         CGzqnzK7qdKljJXesczxp1gepBoL8QgquwSTgbYoxjYciDGkWP5pvCB/rPKS+MtDBat+
         HofEhwpIGweHLBqqrmnlyaP2gZPp4kzZ4GWtbbmnnfqozmZUjRV60WpeqHaXF5NR76ix
         cLsw==
X-Forwarded-Encrypted: i=1; AL+hErFdIoj6oWLK5foUahhTLohdu0xJmLPvsx5pg/+QPVK1ruhzt/9/VURJkfuWNT5kKpz3Zmph3PZRJEuS@vger.kernel.org
X-Gm-Message-State: AB4q+uF3P6JQHw19I/39gVqmB1xXISjv4dkYw+N/eY/ZpS7YQeta6hCU
	8JDCxi1FUHtWjFgnyXAqt0THjM1jDQUEUhKxeoz1gvSbvYvrgOiWPWEiJoZRibC+U/sAe6se9Hn
	y68IEMapVFt7NQzPbBU5UkGBFLCoXzn0bGxkgzfZ5xo5S01oF3zx+sduUltM74Czq
X-Gm-Gg: AZFdTZcTV4mDm3bHoJ3gQ8fwPD1fhu5odUDbXkNb+YcG8Nh1tRxyK67Jwj62/Oiw2yg
	hrFe1MCuTkC2wC3K3uowtCGK+Sx9f/T4U5uFQ6WzhoJxx3Xi6JqS8ogD+eII5KEdvnvo/rcXGPO
	FV/wNWf2EXqdnCBD80AboFRT6dP8Aw1+shPUFQDpqncfLeGEj1CuKPrSeXwJHzh8Juumc2IcFcB
	tTr1GQydpoikuxakrHBFiibsPkhyYIhc/xdbWUOwk6JQQUrMKWHZC0ptXJj/dEbaLU0dWMIGTY/
	MNfI2tFVD2r98YKnjebYqQ3ujesP6xH6yRwBtlzJl/p4vp57funMouwQK4gI3pm+jFE7+Ohu9/C
	mQ1oQEfftThGnhDUtF1sxjCa4aXw3zlkHRMwn9sOfbT0cFxgzNg416QcaNQU//2yQMbnaOcJA7B
	M=
X-Received: by 2002:a05:620a:2410:20b0:93e:84e5:3c66 with SMTP id af79cd13be357-94f126c8195mr603345685a.40.1797582609974;
        Fri, 18 Dec 2026 00:30:09 -0800 (PST)
X-Received: by 2002:a05:620a:2410:20b0:93e:84e5:3c66 with SMTP id af79cd13be357-94f126c8195mr603337485a.40.1797582609022;
        Fri, 18 Dec 2026 00:30:09 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36fcfd3sm36136515e9.1.2026.12.18.00.30.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:30:08 -0800 (PST)
Date: Fri, 18 Dec 2026 10:30:06 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
Message-ID: <yrhmujsd4hoevrhqng2bbjscni3ya3j45euwf34j6kikebr2gs@4wlbjoqt3c7o>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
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
In-Reply-To: <20261217-sdm845-slpi-v2-5-f1c3ef227739@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ef13 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=DXypsMW7Ghs1V92OtA4A:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX0hflKznqTYtx
 661mEAIUP206l8EbAKwdoJrBVp4zLQWCYE/Rk/ccAZKk2uKNOmKdB33V5tO4yjPzZggFoZpD8bz
 +cJYWIVAMDXXsoWEJMIrrd2NJW8Txf/pz7vQjpZjirhNtydX7y7SbKTUtsI3rTQ9f8IvgLQxkWc
 75Ynv2Lj2VSsgl9MW52Pkc53iTcuEE6mO2BV8lQP+GklholerfXdJDUwri2p1OUF83r55bmzauF
 7EEbfUAFWB60Q7O5WVmJmaJ93OtmqXXwvlqSexRibAqXbO0GpCs0B7LQz0/gkeSsKejANUD7++y
 UJEm9PZo9nwbzzJpZRo1mIvWrzQTKlwFeoU4Hb2y3z7zDy/e41yewM3bytd6+sK2oMLqSeTVTId
 IZvvEw+sAAB+GkqsfyimauySsmCAcC7qATx6F9IP8nCtFAPO46XB04PtwwJLgHZSbUIw3APtHJt
 IXWsHwx5kgRBsoGSPNg==
X-Proofpoint-ORIG-GUID: tM9qGdHGC4jUOjVAXLmIEn9ZipWwuuWS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX7AcsTpyEx87V
 pJdIHabn/Nl4Rw/lU9DnH3vDMxV6uEqyBplSRJzA87zCYFQZ3PM/qcyvDhydWoZlcbi9vBF71gE
 vJ7idc5jebUFrJXXaUSJDUSKgmP8xCI=
X-Proofpoint-GUID: tM9qGdHGC4jUOjVAXLmIEn9ZipWwuuWS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 26-12-17 21:45:33, Dmitry Baryshkov wrote:
> Enable the SLPI on Primus. It needs a memory carveout, but the firmware
> is relocatable and the Windows packages only ask for a 20 MiB region
> with 1 MiB alignment, so place it in the free space after the GPU
> region.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
