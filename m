Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032168;
	b=yboleUjK53FdUfwIzSLD6G3eY5qQaf5FvEAHkZcE9dVExYhLaew0mCaDXa+WKUf9tmBM
	 jh0yT2m41M+0Lm0xf35Hz97BCcDYBgQdZejThXp66BjxlW0vhwTm8HzeokwXLAzNhZ9Cl
	 eK6GjxczpD/zxJMzaxQBNpwjZRLiBUzRxfk5/V/4W9Wg2a9iiWZcJlWzEt7bIDnRPI9+j
	 1SEMXOk1/Xm1rYlekldfbB+X1xkGJl1DM3YmRGo8TXto4LJ0dmY4K+OHCSXn2Rtas9A3R
	 FzXNgvImYFi4OYI1qqUWfafi0uzwyiClZwvz00T28fSxX+NftLXCV9wadaHOFrVtLyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
	b=vTWXxPG6mz+4W6U8lidj2vTm46ck/8/37jqNOWv6xGihyOvf93YapbFGN4MwuRzDxOMx
	 NwDuT047isexQqUUUmGzuu25RntO6sCR6Ot9n5zmvGktX4fsRU1cyiHKOukPmoK4Rz/M5
	 PFWS5t5/Nwnodmqh5GJy+Z2INQaxbPrustHSGmnF1qW+tEYCEZmCWDBNB5tAp6foP0hXQ
	 E5R+QOvH6x0iX6DHVQAvkv4O2rQGCKBn4Cy/LtD/432WE0dNFies4BfwjO6igXAW4r7RP
	 sps4U/loi3snk1lWgMkVo4/WtYSJNB5yiuEsjT8k6Km6I8XTNurDKIJxBs0jKDQMWcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n0Zj/bOZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hkSL14Z9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3351606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3351606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n0Zj/bOZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hkSL14Z9
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VP4t1359262
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=; b=n0Zj/bOZvkuJ/jx4
	SW6d0SV74DZeBq02EAOxxTab1jkTH+JYof+NXDQAz0HGrUcAZ3+a07F7QFSi9391
	7VIh+Hw10u01yHutCjynAqJW4gDr8nviI5BKI8KsE4KjYZY9rY4SpClkPwzt/ocu
	h9CduUp7r2d7UQraRgrbynWsG8rXADYTvRgR1UEvx94PF1VHqKs6is/901oK9Dci
	30obl2U9UcVpS7+RUc8MLxgxhGJagZWafGj1iV2sLGV7DIh+dbDzDCKKRNz9ued9
	CkOjBdEkKYVX6v0r+/Dw2dxkVvNbFBHx23KRF7cESuqGlq5MxW+VU/CUJAINmLbf
	PNuAXg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89dkct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:27 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53630cded29so32397511cf.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032166; x=1796636966; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
        b=hkSL14Z9qcvd7whHw6khIw12P1PmM9GCFdtLazCxIQEoDvvKmT9+WQ8jmrThH/CLeO
         NQq0yAadqmPDe2nekiIBCL4bLrQ2MS71pPjYkfHGMHbTKrPBHOMaO9fBUXtO6qIlDuXz
         JOM9i+kUsNwZ0wUJ78dvQX7GUwVk7BF6dIxSbf7L8D76OFDxqNck4sr1EX7FT8w0+IvN
         n+lHi5ECCUtvnOhpWcHMUJl3bWwbjfrFYfO/nmAa6tvtlMVnpz7LmQhLjyyaiKsIFpK4
         esx1Fvko08TQpotkKr/4lTHIjvgP2XsOMCpywR+OrgUxqXlGTwMhDgAiwf7mSFZiqgHO
         wRfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032166; x=1796636966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
        b=kK/RWdSYu5GqjnITaXci67qxfw6xwIEogfl8omJdojfPQr0/W9Zz1fKFlpv8ttTVDi
         u3KtzM+49MLkc/y5AKO5KH5I3TUdMN7szDzRhSh86WgPhZ+ZqJvvnIzkgj6s1OxdOmFt
         3N0ufPMlmJ2lifQdnbn6G59tuYR7H7MLabmZLi+53NNNAzJvaV+2+PzC2SYeVB4JLtEM
         2B4LMcAd8JS5c5hSfNFukBEgyGQaiJFN5a28Wsn1X60Zs3wJTQ9bp+XEAYfwrNuP+5Eu
         t2P6wylAqo4QZRBXoI+DsYiGqet6/QB5VraSw4LRqDZz7r0H2K+ND/Lg6FgI74/xFLMX
         8lGw==
X-Forwarded-Encrypted: i=1; AL+hErHH5LSRloxfc153PiHOphiExPWx27eub55Cda7bPwnaxAiBp70qhYiBrIzqWonRL8L7Th/mKxD6ukBN@vger.kernel.org
X-Gm-Message-State: APuU4Z97WBJC6tU42xhD9Aw/O+O8PGlkYqRF57EnYbxluXthmtlc0wRD
	9dq00ZWWDGGauMG/PLSuE1/dyHoUo6H5rLtb51AyZBbPLVXTi6c6AF2iwjpeskG2wJyAn3ymrQG
	u0fq4cDp8/leFsjltFXGPvzxVk9bnZySXgyqN5HReRI8bIGoAPFbuOyXX9eyWrjM3
X-Gm-Gg: AZFdTZf2dnmBeIhRoQZyOVcCP21Eaai17gxbqHr2htiQwJs/EdDT1CEFA/J96LH/QVi
	NLEzVul89wXCRnRAgdiF24ftDZc2LOqdWnVBJiLKTis45hrsuVl79P5vvQnqCTk3pZbriilPCtQ
	+7uz4YxcJ1v2GYN2hfu8LG/pjHfwCqbAtdsQV0InQFUh7gUawXSSXq82o2m46b4j6esxK1AXjW6
	/x2sOW7wAhWAyHoLOig2EDl1yK0qbpt9W17zglmPDFG4LinCjYi3yJ+R9hUhdAXJgQIQ6BuXQU2
	4Dxnlz2YBADH66tHtG74d8o1Y2MJH9/7WDLr+1CQrmaZMpvWF5e2jiHh53G8c7p82ErsYeAd0r2
	wVwPYqbuoBs7Ib6Wx1DLNGdZzCO81Pd7+lQhxKjh1RxzhOhruTGaotvfVM5DxA5e54gLNuHs=
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557166661cf.3.1796032166377;
        Mon, 30 Nov 2026 01:49:26 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557166351cf.3.1796032165907;
        Mon, 30 Nov 2026 01:49:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:25 -0800 (PST)
Message-ID: <5417eda9-e125-47cb-a7e2-df00e696d80e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:23 +0100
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
Subject: Re: [PATCH RESEND v4 06/20] arm64: dts: qcom: talos: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-6-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-6-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: kwJyJutKoKdsSz4Zf1YcJCR5NH7OTWhO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX6L1Jhvjvpckc
 h7Tu3KW5uYeD35jDIuuBdzkCs8jyJZO7OoGj6paPSNKKxtLQdV3RX1dOGq38UrFW6N1qQnAzYta
 Oj6JfhpmkrG+DJmasi50IlkJq7HAW4o=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d46a7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=llHdCVt3w6ifLJCDUH0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX5jp5NtY8eu8t
 QpDY/pbK+Ji9SE4j1U3m9Wt3Rf/6875okTBxrfslsqobs9KZnQ5/V9BK0vcW9LJ0oxfPlaF7Dxf
 wmCAx/XGJrGLlvm+o6lsqqzg+N3QEOFra0BynOm9/hFcZSuXnBuU+hnVny9+tRNr6T5XTP3K8w9
 RVOl8AXZJFPS5m8G7nq651vS2qb5V4yvONfZ/M88K93m1xZP6XhrjhyPQPC5Wmk4xIYYo+ttu/E
 zLc9PWFfJpxNAR9K9HhgYyOo8AXeebuJtIPZzgRAV4OLEMzoxPqozsAzcEF2O/dabkY44tAfyJ0
 aTtp7xJ4egsmpw0Dj58H7qoHs05iIzKJ1fOcLT7vZjcJJYrtzkg2AQnw/6HE6ET5Lxo3yx18jMx
 7TV9FPsdng4fwK4kzLhcTbE96sy4qQ65rZIOpgsTcrh8wm/dSSLoz8a7msNjETambKc73dpr98O
 S0t7uSUPWoOwYlrPU5w==
X-Proofpoint-GUID: kwJyJutKoKdsSz4Zf1YcJCR5NH7OTWhO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Talos platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
