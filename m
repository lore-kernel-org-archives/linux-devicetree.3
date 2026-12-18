Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588420;
	b=bvwkrGrWk3QAWBkwp/G3+wEh3Z0OEKpohn6qbfqSTwkpSfe/1q0llIfp4ZIYSQhUtJxv
	 En99VmzB6WhGZMKkN412hzMqBkmWpEFeu6UL02CTg3vA/f7HOYEY61YbgIO22XcKvtEj2
	 DpG67UNXrQzSrPfNyiUu7+szdF+rh5qmlLfAcx43EgVUw1w7QZSgYoUjuvNq//OXv9EI6
	 EdP3YcrEX811UlXAlfe4t3LuSWg4IZLteey/TQAfRwggr4IyEF6PtHGmuiGZBUu0T97qt
	 9tMvzBqTeC6N4BdAn+1jfjqZEsckt4E2n4ZSiFxXZ7wo27GkfxzjUvPq/c4aNQzh6kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588420;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
	b=0znHifnQvQyasYJOqKVLcIChxuhs+e27Hd/MBFLN4NhP3hucK/dpwKT/mSsgcF5TEBmy
	 hNMFDWtGAhYerhNyeSXQ4+3cLQEzmLIfEQq4gIWK7ivAKtNX7ENJPk2t0aHo8Zo/1ZRDt
	 BqvbrOk0eDxW/0n+wjY866YqYpXDn5Q4+X2w6Ul8vB5cVAKC80z//6NgfraIYFgjsdylm
	 kraLcCNTeX9LnG4pLB0K8u0EQ55JEs/ResZgn2ANIowZquvbRoXoMrwrue3Xt0ruYMKo1
	 KYX+DZgjfhf+Hvgr6uLvO6NnUwhj9PvV+UJ7c+sRU6yeEQbXGU9rVwcEFO0wqnHda7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYUd1aKi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FMlr31dX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B9C606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B9C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RYUd1aKi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FMlr31dX
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QC251845665
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:06:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=; b=RYUd1aKiJrQjgBsh
	7c9ppEklY8mIEvdD2bZn2OL2QibfosfnfO9gVFZpVvaMm+fLfKi/J4SPQ901zoNp
	deiQjBlQdRqUxXAh7WsfX82rMAemqU/CUsxIPve1MeZYhKl1IphPwXqYxNkxYnkx
	hrGCMgGZ8mvUZZDIKUxg70BAYfLHNhiZe5tOewARqikIBNSxn868wcS/xw/bBZoF
	/vfYWOOr2ZgOa7LSJ7V+LIXn/UUquaO4V91YeX17+OjdXQZEgAPd8id4FXCmb5Dn
	L5+N/8wjl13YtYmmAKQ+pNpNSl74l4svd8LLGN4u/U5NoA4By65zZ1vYmhEbsB4D
	WPnbDQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0x1e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:06:58 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94fd8fa45aeso22565785a.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588418; x=1798193218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
        b=FMlr31dXOlZLfkuIWqCOHVI9wQkMjMF6Kn8k8GoLLhzEraZ5qbIm3hg/DPAoYecn1F
         3ehGS0ZjgZQajgRz31LsPFvsqAKvQsp1N+M9s0X7K93BwbD9L1X/GiYDF03jAvRdsgtW
         sAwWK+8UlUmC/EphCoBTfPSUkq2HjZjvY2LqX5ZPXbRf5bHkfRZgzsuiMA4OvpWjLPEF
         0GeBL9MIrSuKo2zUbXUBchJhp59MRRctR91/ct4d1X7K48fBeLq6EwSSDUtjpnPR/cXd
         K0pOxgcCIo06RnEJc8PqEhFcQvJXg0auc9vwPurluvHdpI+w2Lf23gszJfIZceZ+822P
         UStA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588418; x=1798193218;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCAN4TSp5XUeyFKMxID3f/jftKArYyQVWUENnXbpNsg=;
        b=gc6okeBTdPvRclJRJvfFcXr7bmVqy2TK3O/2kOZcMxHkg2OEpowr+kK74aVgd765QC
         IHH7uXCU6WxdF0DcHlGwOWWAYopkUuk8MQRAf9jStpr8QlTcNamBhPV43kU7Edx77T9p
         eL6B/amRZFw8taGvh/fgXoJIolmiOH04NXXokbvxMeR2XrKlSqBnrnGqHyypbqKWpbGk
         nApl4ZdXyefpY+fVFU8xuNl+6Aumo/NAF7NHmmxzy3+HdDDbrrGYyjZsV6sgmk24uLpX
         2sm7LSNwb4VmhMoDZEv4owpttVJEah9qAHOvpsCN2bOThfQa2AqPAkBUAUJn0qyPJ1di
         XvFQ==
X-Forwarded-Encrypted: i=1; AL+hErE3Cy/ZRAh4J/A8DdaKT0eEHPQBhLbReIHJ61jcFji9q/fZsYguizY2oGvvQXxNKabHIRwmEM2iiKtx@vger.kernel.org
X-Gm-Message-State: AB4q+uEcwBK1fGnQf5O2jBT93hBPOeQo7LLm1BWbOOZqEXbEbWM5oFkt
	A/jJpoWmqyGfmzddRvzHooUqTV4cOI6+TpVmalqfvrsKrvs44mF0oheUyE/ucnr3A+sOTdLb++q
	7fdOMI0Tk5wKugW9Ef1OlpWhn5fCB7qvT45M9F9eePYo6R2hXyJb8/KBfBOn2IyfM
X-Gm-Gg: AZFdTZcOJvhHM7Tn6a/JPuKPAbQKNhLlzkUMvq0ouejuNx0BqdYtN/krGadaCSXCD1/
	W3fQTZRtmDL5Ucw8PjhFKIxmy9LhnRRriIY4SXaERbgGYWbTb47llep5d1ix6H4mMbDE2/nmGyh
	RBqxOORTriBO9bctttEpznDWPtVmgqN1LlpQBKA7ohRbZy1S4YdXZkEukXwZSbFdtQqrB99wza/
	EGMFjxni09kppQGVFWHSOtalekVGEeUaYy8YVDApt5uDE25bDaGJnOlRA+gSix0UA3MqrAFzC/u
	gcyljPy3bjATk6BAibd0tvb+Olu+EAcX33EXRUL3wFsASDW5tJQatmccf20K5fF7gtn19BamlB+
	G1ASCAS69FE6l57T/2sNfpNA18YvTqrgcXOiLDddX6aLuIrtgLK6TI0hgo5wW7c4OGQfkHF4tRn
	xr1iaeqA==
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr758047685a.3.1797588417849;
        Fri, 18 Dec 2026 02:06:57 -0800 (PST)
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr758045085a.3.1797588417401;
        Fri, 18 Dec 2026 02:06:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8063e01b8sm3880194a12.29.2026.12.18.02.06.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:06:56 -0800 (PST)
Message-ID: <f9d32bf5-e349-47e6-bb6c-8c3149d67de6@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:06:52 +0100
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
Subject: Re: [PATCH v2 2/5] arm64: dts: qcom: sdm845: Describe the SLPI
 fastrpc compute banks
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-2-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: bZz6lIxAxGeEmPwn6FZrBCBtIWNty_cz
X-Proofpoint-ORIG-GUID: bZz6lIxAxGeEmPwn6FZrBCBtIWNty_cz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX5lL9t+EH4uFj
 6qyqOpJYhxYH0z95Zm6TRClv30NqXJUC76X0RZ4y77E03RzpkLKV8v+IubaFSbN316rAuyo/RkL
 8lXi28uzfL7b7je+Y0P+ckVuB0ympR7K0oJ8f9GkvOaPfdNn0uRBTPqGhZMOmKQERwdhzsPHXMs
 3Mpz0GgOJznTRWfugtZF3WbrQbgGWHeAizBjmMUpsH1S1uabmKSj0G1PdZThyWuykZp1iL/Gm5u
 2eGkv2YZ2o9RMHUt8eVKRMUZ3deCjmY4nuvSrYp1uMsqvqU6jfFc9ANIfb5HUGh+IDHnpcuyXFN
 9FHgNcfQAs0e5mddXCmQUe7cIRrSmX2r1gK/xeFqJlFEvzCEe76D0mvsyMLe19aXIyR1RqL5iCg
 quDP0a6QYYiqhus1GP/N5Z+cF3pRjHuNrgnzzrM1mfiMD97Gm9CVl4L3/rES0Kznx615rLp3jTo
 tQZo/tCuc2z479wJNEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX6/R0QyoHiHHd
 UfUBRxfm72ql1L677C7OMKWhGPO2Ax7PRp9gV4ibxx27M11qPfzW8f+lrUzoafw3d9jFXU74tCt
 pAjJKSN+532bRM9AiHW4Nzga+7huouo=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2505c2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=iBGRMNwyvt7ilxkz2F0A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> The fastrpc driver uses the reserved pool only for session 0, so drop
> it together with the VMIDs it was shared with, instead of handing 16 MiB
> to the remote VMs for nothing.
> 
> This depends on the SMMU driver offsetting the SLPI stream IOVAs.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
