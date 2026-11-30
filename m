Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028017;
	b=xzsR9as/vtXXqqAq+9vNFpHWNa7rMGnYl2FI1ais7dE6IJo3n4WBngrRZZav0A9Zb0oc
	 Yy1YHSs0/DKBE0SbHJ1NGiy6dG2nwNJrvDlSV78lzoxQWOJcsHwo0qfXZ3dYk6hPvgd6o
	 FWsh1BmMLgx/GzAcVNPJKzqAiikr7HwqE01XO6cAeOfSL25alkurYZyTVtsK7QaXIMIv4
	 6yrSNoexjmxR7idOrk1Z8w4rfyZ+xxQ82IdCwRheJV+vIsjLNymDTQeL6En4LLjyon+9d
	 Nud3aM5ha8BhAuevrt2o5EpcSZSttyWVRk2/2axkGeQx7zagnq75P2Hea28P2SjyKCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028017;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
	b=kMJ5C89t99eijPIUYhnbbNZYeVzKTV/cmwjaQBeN0GiczBFfW1eY96TMXab0/VCvnu14
	 dxYUZhp2ZmvLS2gxiOgAOUPbc1xuA1yPi9xkvQkuICODrknRI3KvjsE8aeiQBn/zVJOsp
	 6UWvC5mGVoEOa9OIPGS7vYLUjufpLXWtR3s4PzGTdtbnVTGvOl2ayBI20TePegZo9gBW7
	 NNVEHC868KKNoyrWLUnOPiNQgO67a24JMr/A1a0Jg4Jj1piwQLa1iE/hbZxqs6+KRqbPb
	 aiSKJpMPmTOsHCywjauLDD2phi7KZwCRdmmvu5NdRAxZ0LwFJjxxuwdHMb1/IUskfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bQOlEoy2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPCq5MpL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C762606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C762606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bQOlEoy2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bPCq5MpL
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GFsp2039594
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:40:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=; b=bQOlEoy2klWIOKsd
	bVVRjwvL9Xeew0KgEznX86oo3m6sjG0MejDlMvdmGV3q9/uBwF1rQXeaAfsjyiZu
	q1LWyN/Lk7ZbzsvoAT9ljOp5JjK8xtFF70CpZdU4+gXcffWD4ZvqK0t5OUfZ4xH6
	sjbaKDoE/NLpE0rpy+PM1olMpf+vDaT/LwEBOJxDfhmKvfM1TgEQNkLC8AwhE+fZ
	boMh50AzhFxCmitovUaoJhntPQl30WPQYrnB+jCWpixpxOGC+Fs34Edicu1GU7mz
	rPqOHkfIudy/VWRzBbKj3rhWxoF+HayXOAuUlgMBxQN4843LY2rgapj6A0qnYwyJ
	xx+mcA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurrf2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:40:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so15004451cf.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 00:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028015; x=1796632815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
        b=bPCq5MpLXlDKYeSi6/HtTO3qRKjXBnOGhrO644IpSdvk/a441DIkL75z4AmFdxqvFl
         o02OnC5lDllRtgEvuhlxQ97U3pLzJHzBoV1E/IYCCgSyjRSVypE4B+c1CqAv/x3i8R1q
         KTqCzfWtHY4RfhuD9vOy/SpmoJlzRZAqYZRngcSYwDihsv+J+FzwPIyC11Jh0l3Sl3Jp
         NtaX4t/+ud5IXCa+XT4wgKRkDzjQuzexxF62J/kFyKc53ESR0gfN959+owoRgvgvy6Lp
         hVTzfcVNSS0rkS3f+6q98KMMQEpJtGHKxEtN0pI6/Jg/t+wvWenZmooUlbDIRpp/uDRR
         LPiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028015; x=1796632815;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6nsm+8eOyp76Vviae+gYp/iFo4ai5v1F8ovDNIIyNI=;
        b=BZkrc0boAcbNkUBRUjf/+NJsw+yFRtJGh+of0GM7BdEO0WTNcqsK2MRT6Zidxge8bj
         Rxpde0q8k2khU7RqlLxS03FyCe+O5lOi9XR0TOOXEI24KztcSyQDNVLWN7ERXx80w8Aj
         NaT6p19PvZpq/DckLG1YEoNZEKQHFtFryvtqi7pH/g9Lh3zOkCQSQ6MUTUks1GH+b5ZP
         Ud0W2egwX/5lcUncfgCyBSC7YgXwXiAC9RmMnmKBKIKFpz0+IZ/kHP1nc/xJDupuFRk/
         PNIQqKIHTZT3r93Y2733Zyd5bj6REbZwP9N8nEvfnlpvdeVpo6RLysTlvvnWFUYQqNq+
         ZtVw==
X-Forwarded-Encrypted: i=1; AL+hErG9JLUhNzToTODnKk0VzzKtLqKSXxrSplaEs1GgMx2pDS6oqCaAAI4PyJbOdTob7BY7M4/A3VF+SmVd@vger.kernel.org
X-Gm-Message-State: APuU4Z/R9FpN8qaFgzH7EH4yCGsp78BYfRh8aV/wI/kuifDqrG3HpChL
	8nXUPzFAqDnfl6jtcUXcgAJsqNknTmkXJiAxfL7EGEMQmfUJtcVQkiNGJah+8ZAcsSxS9SresdW
	B9EClLIhPpi3d5l9Crrwol12P0zKRMOAR/MzqPveb1NKFEpMstFeywox5T/Yi1OF1
X-Gm-Gg: AZFdTZe6gAJn19JLfo0pKDu18QNJI1gIw6/MG6w4Ty5MYBnuy+bPsaoeG7GCEV4TBmy
	cLzz3DOXjE/Ay8zPaGauY/FhGFZofXDJrxyebJgT8GOPnQ9oUnIYMZvWkTdXauCzYAi7CU4Hgfu
	KawmUTFPLMefsGG1ozPKaTC1hQ4wtutljbG7+TxlJIQ8mU3vsFNNiUctrNh4VBpOxko8zzGdjr2
	kCMr+hYgbF9ViscPbO9gj+VEYSqJt0c3ooEDf9mrGTUPcAFmnxpdEoEoW5A8kLsycgpgZaUtPFu
	xHGZH8+UCWryuygqghthOPHSH4IO2eISCB+9Sl237G6KPa4u9qSPGGfW2c5fNgaFrtjaq7bN6O/
	+yOZeENUQ586LxHCS5OzCc5hMTTZesZEkqiJhE9HztqGVfDgXE6FQy6xvOIPzFdlyT7bQKhQ=
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580978591cf.0.1796028015242;
        Mon, 30 Nov 2026 00:40:15 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr580978291cf.0.1796028014776;
        Mon, 30 Nov 2026 00:40:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b00117dsm1129622166b.80.2026.11.30.00.40.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:40:14 -0800 (PST)
Message-ID: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:40:08 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com>
 <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com>
 <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com>
 <20261127231445.3623202-1-lightofmysoul@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127231445.3623202-1-lightofmysoul@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: iB3YcJLxNm_CXCGQ9atzkhOCNhvXg2nS
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d3670 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=s1-vNi7zKW0dCdZMMZgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXyQG83JTm14sz
 Nccg1dihNtQgIDKL6vSkuu7YnxYCWw/Pc9niY4ypJQ1GFQsV9X28wzE4ueCx0CnkQSzbkw6xhOb
 9W7fmRbkzZZDgMTrYNbGcwlF/0HnltpG0k9jlu/Fryhv4iOd+/0XDzP/unMoFLjuvYO11WmKEki
 hrmLiDqwj1zo6GZ0q6SMLOV6XXnPqBj+zlZ2tHkFg2etoNzLPsWa311/ER+FSbRUOkUm7fP/Yu6
 m5gwsjdF5JzAEj76/q/D0y9cBPlD7vlUsv+H9nMZNByJHk4Km69NUGP4Sz6RoK2nKlk+oOwcHnJ
 wHDzZzEIKil0GtNHvh71MbrXoR7Oe67O7Zj0bw+FjMZizYUbhllV+5PwNvJfJOPHXyf391SC/4S
 dk4EEwye8hQfAdUxg2y6+M3NIHSJQ2fWBSW54ANATBdaudbrGONMKBX1a2295/MLav1Jjma+KFF
 9q37U3fjv6zrUtAnSlQ==
X-Proofpoint-ORIG-GUID: iB3YcJLxNm_CXCGQ9atzkhOCNhvXg2nS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX2Z3uAxck4w9B
 YTJ2Z1t/IhvC1ypqz4GnP0Se1M/22/Cju+rhrfX3rqD4qyaAsYlAXXDzNMVy1Tv1EG8jMX2A/zn
 aVyY3sJ2XqbXVEZUvTzpZSSygCEM7Wk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034

On 11/28/26 12:14 AM, Stanislav Aleksandrov wrote:
> On Fri, Nov 27, 2026 at 02:58:40PM +0100, Konrad Dybcio wrote:
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Thanks for the review.
> 
> I've implemented support for almost all of the hardware in my
> local branch and I have found that the headset exists in multiple
> revisions.
> 
> So, I'd like to make a split:
> 
> rename: halliday-samsung-xrvst2.dts -> halliday-samsung-xrvst2.dtsi
> add: halliday-samsung-xrvst2-rev22.dts
> add: halliday-samsung-xrvst2-rev25.dts
> 
> The .dts files will initially contain only compatibles.
> The real differences between the revisions are the DMIC drive
> strength, the display panels and their supply voltage, so the files
> will be 'empty' until I send my sound and display series.
> 
> Is it OK if I send the split in a v4, or is it better
> to do it in a follow-up?

Do we know if all of these revisions shipped in production?

Konrad
