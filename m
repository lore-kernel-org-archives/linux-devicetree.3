Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582222;
	b=Mnd021CQb4GhpT/jhG152sFcIMH147LulI/5wLvBur8fUyuL/UskE5sk48anpycZFSwv
	 /32t/40xe+riie0j/OTgraaAPzzh3tP6nAvucg1SBEVszAVJpUpx1PdRZZsR6NwH+yy76
	 2+1lMA9n5sb/vxlxStucrJQxZ7vpUhq34/C10GfT6chABU0sQEuUvM3GjgrCfaXXw7WLF
	 GU8lPNHLLeKUAebBvGrwniOc0kkA/fwE8bvrdD3+4z1qJLNuUB42tApiG890hGoA6bJye
	 IGgkTOOaIgSA9t2d4+bGruqPWNQL11ATXyi3gwyb4ZGBabru53UGSjUP/TC7up3nljw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582222;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
	b=Tx8pS8FHa/T5qvpbP+D0/Tqv3xQ8oMkkQf8DhxGsrUiRxzjhSsxM6vs372x07wVVAHTJ
	 hO/yAKSVd4+TKBiwUsi70nzkwjCIBmBHXAI6M4iIWN89YwABAUNwp25uWcgGkL0cKIK9y
	 pAbefcj2JBJAikEygDhqA1xnMejGSsbumahNktGFpE5TWfbZsfIFT4lsGRt6yjNiTY6iA
	 V8DULuaYFOoha4bNHFCufAzmNgZpe5ZaXQVFlgQCm35V/V5dwiIKBKf6+Fr9JtKHtFUYn
	 x0teOxCV9CufKsV9stCLdfyND8iI1EOJuY+lhBCdSeFIR31Oy3+GgVQi0NUrVoM0LXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVRRnhYC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fD7zieAi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34322606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34322606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVRRnhYC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fD7zieAi
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8851471268
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:23:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XvdkgkRlJK8QxzRJVXZClty4
	MuZUP+WjSeSKR1RWDto=; b=LVRRnhYC8TPFoTB9HW8rfEIulySn+jSmqyIRotpq
	J+d4gWysCrWbMBlWBqIRPPjsbyYqGjyx6CAe0Jh8yY4rOIrCFdcPgiOXCmLJ/S3d
	uS4eTE1QJhiCdM/tIseYnJAMzNeLreYjtVAihQYla2CqFTON60RtSLqg/y4n7WLl
	LcBHP2fuSGqVupmYTAgXZI44MkG9+Hlf42mt5tB/0ClvH91VenuKiZHYz64Bzo7U
	SMRoh4+X8MFu7WkmNC8WpsRA+9pZ5sK3t7LG7OtDuBmA3k9uSGoIGHIHuRhxst58
	0cV601f3OFI/StA93eBldXqs8rukiwooFvcpDKiwjgteIw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59awh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:23:41 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e82c0d587so304492885a.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 00:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582221; x=1798187021; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
        b=fD7zieAimwLGYyuv4RV/wEoDN/zk+4zM9d+PF1/LMudd5bo3dZruwxJxetPaiZsCUF
         5fSXXrPWu3LISck2UAeHm1P/b7NPkyalG5esbccEskf6xwA2xA9U13Rebm2lJPJ6ubZP
         3aKCo8tQZQsR7Mze+iNHFEl7aJOok9ttIAVlhdfSZ+q5+J1g/kfrpLj+qgAFehhMAHU3
         1VuFyu041n22UW7aHkL+JkbWQPIAKSoh44lAXOgrWJepNKhmNvokthTNlkctO99Bdfms
         iE3Pq2qsgkJNkyDkwSMA1FRvBfhJiv25K2a609YPmHQF6MXiGPKB2e+yYohHzogZErkg
         D2Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582221; x=1798187021;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
        b=t3tvhnSUOLapf3/44vtv962DHtO6VZ6b9T+8Mu9d+XgOH2T14l9ZCoTe/YMXfz4P0p
         LroyvRG0qotWVYH91CYQn7xUc3A3o7ND4EWQN7uGbZyv8kxQTf4bpDFrdi3x3jjvTSlT
         fi4rh9whRxuT6MNnTInEIk+ShuYn4kETxHGoKgsI8dacQTdRBEatsmsbltjolwbEed6P
         6eJFN+4tEftcP8cctcNxqWp3eOeHHXJvyz3g9IbtwJPKQ/IafJw/FGAlAOM/lkWKGYu6
         NX/uMLfrW9ypUtfCjyNBsqZ6OG3xEh6Dj+yx9P5xKnUlM8R5kuy9fK6Gz1Z47NR0I5hZ
         KZpw==
X-Forwarded-Encrypted: i=1; AL+hErGgSY5fjeQaVCnJA4ev2wgHCWcVZD+T22ei5RJbi0y5FzG5nBvFpVybHMiDo3AJriVx2yhvOs/hI2xQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHLVSB+TrGLU4A1FCrlmHbl+aEqVTT8GIvIGqHo/NNGwITVYk5F
	bUEwNRUjVZZ4ZDtaJarQXw9l+AIgsLPlifb2tj98z+ml5tlZ4wdLdzcsSPqkdGvFs5cKrHxL3pN
	MnlWui6LUglERnQS2Tv++tHl4SQxnLarnAVGgUkKDKWLObV0gm1zDKr3HeNW7lXqF
X-Gm-Gg: AZFdTZcUI1a/st4wfRcwit48kPeBAKDY0czN8lNEuLZCVYpaRW1q6U2MB+MfBZBs5cO
	apWmIYngsGu55v5To01e6kFKztHAbvT3pewvEeboVo+QMYKYKLknOVzqTHF6eFZReERwu6W0k6k
	kARshQDkKrXGJ6bh0jfhjtEAE8fqvIQtfxLi4NDASqdvv6dMj15WZXXvgJrbUNZUB6gIa2qQIuh
	2/6nwl3hE+FzIOC7Zm4BEEmM6amsn0HPx1w/SWveS1fU1goWFY7pLMExFAwtWT9GklPgH2XyKFT
	pvCdFKOLCSyOVoNGLmTB+5Qp3Rmrwx2LDSRXc7AKnvffeIiCr0LnSYsCaWuh6JmjjVcnUdFcUim
	5ZXwKZKdpQA6njP9YDo8aDuUGRjKMFG0dsqB9Q7K8ieRbY1JrNiWj4O6QeNhoD6ytcF4MsCmdZq
	A=
X-Received: by 2002:a05:620a:4448:b0:94c:998a:1214 with SMTP id af79cd13be357-94f13364708mr839432185a.75.1797582220360;
        Fri, 18 Dec 2026 00:23:40 -0800 (PST)
X-Received: by 2002:a05:620a:4448:b0:94c:998a:1214 with SMTP id af79cd13be357-94f13364708mr839425085a.75.1797582219706;
        Fri, 18 Dec 2026 00:23:39 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec982a2dcbsm7436836f8f.57.2026.12.18.00.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:23:38 -0800 (PST)
Date: Fri, 18 Dec 2026 10:23:36 +0200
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
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
Message-ID: <bix4mmkbhwdfbxugu3ijaimijmgokm5lka7edplkeqfyh4xpiv@jogi7uwx5b77>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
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
In-Reply-To: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX04bSb3lqSnu/
 0bLMb2A+05ZK1QSZyK2ccVDbEM4dG0/VhlZxd9++coQMb+8CsvKWjilq02U630Qi1oHLlAXyc/q
 GmcN/+DHAWBPE2VtmXT4GQy7BNKouWPAi/+WwhlKwO9/QhftY3d4pXqYzQZA2u6JcAa6AcpIdHL
 SKJLqRyIP/z8HiGTZr6EYg8YrrSsMpO0clnAsoER6RjjBMeoB0VTdCUyh0cLHJxct9XZ68vanRR
 akRBLD57S/bfseLen6bEFvXPZ9rTBz/khovjZX9JBL1pm7r86fm1UxD+EaMFFkOaaNugZaetyQH
 FKdW9OShCyTMGROKnqQARgwsevoVyPhUHM55VkXJrNrtutq/Uvf2HfCmB+fgWfYK//4LB9/FUxz
 MKvFaerDtrfmC1CzHzlmZEXlQ4goI1aP1i5hzvXEwaGGXfAfqkfsJJpjYZjrNwDQqwAxaSQYJgE
 W5UGb+A3BDIDtnZuH8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX+NU2owd3oIXp
 N3P8YM3kY7V+6C0S8/jE09sEUVSL5ZR0OQY/vk2ezAt2G8XEz2QjWN3yk1GUFbwbMkVQi9JsU4v
 xxNUvlBzKidvkvusY0KgGkQJUAj3YwI=
X-Proofpoint-ORIG-GUID: 7RWGZUrWZbj0EJ_F7Wf9P-R2pfxPViJu
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24ed8d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=2EMTYWiyvM6wCbhyeOsA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 7RWGZUrWZbj0EJ_F7Wf9P-R2pfxPViJu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 26-12-17 21:45:32, Dmitry Baryshkov wrote:
> The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> which runs the sensors stack. Add its remoteproc node together with the
> SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
