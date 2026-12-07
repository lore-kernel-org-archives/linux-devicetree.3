Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639710;
	b=w6xo0t+0kWQ9wW2v1BTTTe1eKHMZlBU/AJH1Q75ydRhrXxbmRnj4BYQdKa4p+JVgpMb/
	 PRedNXqL2rxxBt6FR4/p/EAGacBN1YMLjuF/tIxjrLaVRYozidcS+EOletwy9CC1a/Alv
	 MmU0jmCKXO5cVVMe7WtgQG6Vtf9DVMtLiamGTrC1cBRJ5hZp/H7hAFDunfV3IUtrGE9yG
	 giNB7xPPht/p6jVPob+H5Rxy1+6AqRbVcPG81+Ux9a4A96PpSi69sL2D8zsNLTpNHYJas
	 yUQSmxGoVryjc88RnKW6Anklzcf7WyOarlM5qyZy65tPWlmRIckAjZ/zm7fuO2+ONpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=;
	b=pMJUqV9x3BbzTJiWdE6eHKbb9gr+ho7uKEXR1XuyupQdpiIslaF2Qwkk5IY5xKG/yJ/S
	 W4mZexFh9qo5MqbQfIqgFrzbQFMDB9isDeTqUYsq703iDHw7evyDcmMP022O4tR/+q+ID
	 sdiN1PunbJnSNniKfsSdLltMw9iQ7J6MAbIbn6jWXTloWisyOmvG1XxaYSundIHDsYeHP
	 aB1xX6lC22fzXbEf9LxguXeW3y9Xqp0rDZqyNaAgdTQhV51+6Ga7qUOUWnxpdgYBBsDh6
	 gFUbj230NhgOP+K+fXF1JFZRYlg2U8brDEomMzdlUoZa+P08bA9zIwdAyS0b17JrllQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cm5BwyZq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=De14It8y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D195606A338
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D195606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cm5BwyZq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=De14It8y
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQSjm1409606
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 10:35:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=; b=cm5BwyZqvD9fISRm
	m8nIv3NsZk5vfWXDy1KgV/zxs/tDd0P0YoexHMuqVpLspCoRyoy6Ogc9LK8UOOSf
	pQxdbu2gk1U+4y0aZNht4xZes7T1J2YN9WOfIrRZ/qgOuj/iBvLcFF3zNQivg/YU
	BsTnTzxpWlVPTeragz/Zd1ZgEV6oLSH/hYILcqFD/gbBQP05LMa8OMuE30YMPTNV
	qD9iAQ6Fzr6BO9n8SxW+6LJ5vPGUca6giNM3Sm21NSw/xBOm1vBQSvyOq0Bq42K0
	PhH1bw0AVdVX7aD62bTWFoagoHItCVKEzXbIKFEroKUmNUN6Mhj3WtmD6T5FvuKs
	WDAGtA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvy1r8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:35:09 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53630cded29so5689611cf.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639708; x=1797244508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=;
        b=De14It8yutkdgrGq4+5fEyiNxZFV9IeffvMkzyWZe32uJdu3/GyqPkrZNi5lpaqxJT
         0z54B1L+RySSb7MxOyBepA3xgQ5tj48nT8wcpn2vCzpnvJdyIfpkyyQzkvtf3h4P/gre
         nYrRVo16TiVfV58PJ83VVhZIiScdbFcpI1s+3H7yD9kkyUTJl6ciA+jTX84h6wOE1bQ1
         UyVdbPZ4nIgy0UR/E/T/pGpQJKmN6GZ9XCqq4CUrWWlytbgBXRVQyqJzSxXIR16HU7IM
         MKWioD8canZXrsgH9g4jkEj9s1QHtfWJjJcCv+s3wO4IaaCXLY0ak0qj7l7FZiU7HfgW
         2XIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639708; x=1797244508;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1qRTUiiGvr9MZYU+YW2Oy/ZmgL6puxze8t4xnyIzmI=;
        b=rlZqtkdoxHsFvh39YxYlFiHrEETBErt25MakPly4F4f4P7g0MxkLM6MTRdQ3zFC4aX
         JcBiFcNE96/tISUxT+dTj7HUryN6AlHiHB/eT8XWHAAW287M8h8bLrC4C40BgXdXc75d
         4M1xkvqkS9hlQsR7j12z14AhCAswXE1uRycpya2SIamSWjlL/G5qvKna+gHJKA/3gC66
         t6zosIor3fYvEwUBDfvNoRDxi3DklBgABSp9A1ASVJCFLJJ1dAoFO6HdYPp7j2J7Hj/n
         /9eF3dOIQ0e/jZLyl9vecTy0fjl58erD1q5Kgq1sCv6syagtONr30q0ftiz+ejHZGrRF
         11lg==
X-Forwarded-Encrypted: i=1; AL+hErGgS2Ljg4GiJ/PPg/UaQginoDr4bcSTCscq9pE/NoubWgwbiyOsDbbVXO+L0DvI7n19aasqXQmXiIRZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/PnjUA8R6WLj/8G+DxAgTX3BuTmX660xgMmoWV49XufonKuWPM
	QhCzXxj+rUFJ+KI57o8MbI1zfofsv+AZDkvQssVMBeXM+hdWWY6Q06CscGMVmmOY6Vl8QPa4VRz
	i6rLyp7cA2ZDoSCSCsPbCcYgRF72/st16WL+YdQN9ufLaAw/A/gHPniXKpFmv+1Ub
X-Gm-Gg: AZFdTZda0zaes9g7DNb/eIJgUXbQNNh+KKEJeLkK3eHM4hFwqEXQ0vFkXLTzWzvGXk9
	twsNs299mNEqsmXQUXngwI2y5dsw+iyzcW0Xt86+zsUTl0nHFrD6eyfZWZwrE2O9VA69IYy9bjq
	WDVeCRJpGkWyuI3k/KSEd2AbbItkhx7CxOZrtgAOnNhIJjoEZANdTudl4U/yrCaPIjtRHqlWuvQ
	Sc3AuDsgWi6Zmji7qPF+N7iiZ/ienhEkIaaBz3yFHO/LToRrooHpPZS8AgReGtpcAZ2XjU14DBY
	8WDSD4Un1Hup3GPim7aUGabH3K8dJgOGL1TdIoUCsVHNmPtCyQs1KTv4DpwMjgR+L+3rf8wzove
	D9qNdhqn3H1Wdoy6iToIchCGB6E1uofTScwJQc3NtJtwaewWwXSR8jjpoK2i8jZhG2YRmzg==
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr80519011cf.3.1796639708593;
        Mon, 07 Dec 2026 02:35:08 -0800 (PST)
X-Received: by 2002:a05:622a:a8d3:10b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e4b39da7emr80518821cf.3.1796639707980;
        Mon, 07 Dec 2026 02:35:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b7ecbsm412829366b.40.2026.12.07.02.35.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:35:07 -0800 (PST)
Message-ID: <42cddf69-c4aa-4397-9a02-f3144577747e@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:35:05 +0100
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
Subject: Re: [PATCH 1/4] arm64: dts: qcom: qcs8550-retroidpocket-nova: Remove
 pwm backlight
To: webgeek1234@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261122-rp-qcs8550-display-v1-0-d513d9819a34@gmail.com>
 <20261122-rp-qcs8550-display-v1-1-d513d9819a34@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261122-rp-qcs8550-display-v1-1-d513d9819a34@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: GIqFSJ9DR079UZh3_56Qz8TmLayHyQbP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXwZHDICHmFZIa
 icHQ9saqLvYtm/GVYPM4YkD+CBICXil2RMVgsaHdCSArRblT1bQHAqOHCcBwLpDuPq9MvTU087/
 jtbsDG/WGzV0ikrp82A73b5V50MHB2FWH6pLoXnzpBtMV6m2D3eyphnH77U0rHERpcJ4+KrZrJL
 a8+wTucWp4nK8FZhhwvknAEmCA/hvNAKGHdtVtNc1zQ8W/Et0M+bXytgfNIpHZ42eDGCuyPV99d
 hlijvkFRuIpYz+V/8Y1M70T75faO2FqAopeWiuofegJcZDP/aT7sbLmaR+V+S8clEBU3m5QaA9P
 jZkMRDSP4co2tePUGvpwnUME6xLbYoBKANB7BbTfuPTuf/ZPNz7DzLE8Xx4NwRzF7mVLpuSvl7T
 s5W8uQjV/Iz0d9E+uhqnFTEshonlPPOWEgazz8wF7I1sjed8ptYrp2r9dtaaaWky9uu49+pRifw
 cZbFFVCaYTvRb0Ss6cw==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b168bdd cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=B_kPHPQ-aKPfKzfxQ6oA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: GIqFSJ9DR079UZh3_56Qz8TmLayHyQbP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXwMcfwaPfbuLu
 IxvwdWmsYcCjj3Voc1ZmE/386Yo8mxcxNVF4xEP/duRq11tC1qqrpN3pDffZ4I2V0ykNwffm9Qx
 5afLiWdsVc6yz5uLw0toXUwQKEBW1Kk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070031

On 11/22/26 10:46 PM, Aaron Kling via B4 Relay wrote:
> From: Aaron Kling <webgeek1234@gmail.com>
> 
> This device does not use a pwm backlight, it has a backlight controlled
> by dcs commands via the panel.
> 
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
