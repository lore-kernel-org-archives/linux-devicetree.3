Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807440;
	b=IZQnp/u5pudo0nK4MqKaHySSVU7XAyF5Xa4U0MxXf/r7PYY6usrBAA7UWUeWYldZ1QUC
	 1nbLmDgwVawfhFZK7YSmR+Kl6EYcIO7CSkCw1L4iHhvNIh0jgAK1gS+WOVLcYNBGY9NQo
	 Ka8DmYZysn64XoZVoNXwOi9c5VZHGM9PUAoBiWBo8Ee/gJIincYXdJpa5860OOr/aTfY0
	 l3RQPy5MiThavPuHn4zPwZKnxk5t2zHjTm078EtnmGA7qXz9Vu8POwNa3TpJGd7UvkuVC
	 0xWnoox9yGWkYunXfirM0UFzk3LkpA05c7KStAEinp6xQ+oiX0MglkgonAyG0JjdjrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=;
	b=H7UFPf/T2Y/jo9foh1LcBRnVh9a+WCg3FZmkRIz4vhbVA9hRXSybVXVYbAiZBeG9D/tV
	 BKyq62eyA49FCyVwpSwM8W0X24RQ2FBeYtZUIB/532d+qqSycBdFl9K91pbavwn+t4N4a
	 +paHq7cphwyQmaVHepTfRMKp+AWqEwP2REDeJLoXgZBCNaUBALGiQBIVIy5wiW7n0C+qH
	 H1FQ0A3qqhL9nbJ7mSp2hCJwzP9K2ww7w4tfsWmEk+3wV0AtdhLms7NWqVdg/WC7g0KtU
	 Z31H1BERP7SV5pSZEpmWd1SvxLAGtmJIUvfowLTaI66WiK17X6unPlSqvL0xGabqszg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xp2Bt4k9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4FrDTf2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DED606A33E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5DED606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xp2Bt4k9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4FrDTf2
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aSCB1111146
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 09:10:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=; b=Xp2Bt4k9jpHnrKMC
	BfevGEU4q27xZ0ZPVS+FtRwR4QMIxL9YzgCN5FugfaCyiV9HRfNZ7kXSQ3HP5yrL
	jlJBzKenl7sxojWzV3hZ6YJD3r4vGm+nv260w004JB8/lcN3a5B2YVHjEyEtjT+O
	Rug89HLy1ZVMkxkCGWmQ1cb+eFUvLvm10PXRP0jesa48CqouMKoGO2bLd229ysDC
	VxEF+hRB0IbykWOCzu6OYab/T0snJtySvvC47x74H/B265DSagT8xJbpW0XwJwP1
	xOBRuTF1LiDHlFEt2Ei0867GLb16FtGShE6/vKpUY6gWAcxLAMIQ3iYP77G/hBeG
	K8Wp2g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1asu2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:10:38 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc6fc65ebso1396401cf.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 01:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796807438; x=1797412238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=;
        b=C4FrDTf2/xgb8dd9tyc1NGJeE2O0lXzxEpVPI1KBfTLK0qXFQpiS4Jm5xBJfc9yi1S
         14rJ3//jdmlvxs77v0Kb/RB+29lUNAEWglo6ZLNWt4EYXAWdgH6JbMM5F3FOh27EZFK+
         uJxSKmVoSFSN8LWwjJ1HxIUNUTUnWdlaglnHRUohThfYYtK8RJ8hHX+KXAGTa+sLPay+
         REjaLwJM2pd/etuuL6lsjGpMK+tHhMFJerYY5LBJfFf9nWQ9w8FuvFx2l5uFIdOWRHfP
         PIPVGF2VbH6Gr9DF691UxDUuqblpHPYCkVSMPE8qzntJjIcemnowKDw2YJtGxhXFUgbT
         Kypg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807438; x=1797412238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=;
        b=l/ZNQZfzMcqHJ5N8IdejVDwbQ+U/kDUxzAFCNl5W0zuinPteylJtncC6S/CuqNRLyz
         2TIJKJUpx8S67dCQFtYfTT8bxS0GBHuwSWbsbgHqq5iGQjN/WYOAvLXjqp9sEBy+x2c0
         /0Hc/RhUw31JfrH8JhpQ0TiQZW1MJReJPCumRf5h5h9ofF5HUWAqe37ft6FBmn5x7RBx
         U+iaUsQxGMBpjNF0A8qsSi2me6me+oNPz2LwtM819dgceVRRcTLX+yhTzh2jZ78HIoj0
         P74N4b6MkZ27JOKu+vIpVaZw8lXciwaArSTcEnJitcTJ5F2HDBLRMnhUfDM+c56jF2Pe
         QoEw==
X-Forwarded-Encrypted: i=1; AL+hErGPP8q6GV8H/wsqjyJPYvC5lnrOBY4sBL28kGYM4YltIPa+3F5U3jc46GRcVTBlbPWbSAoK75c8S1Q6@vger.kernel.org
X-Gm-Message-State: APuU4Z8LmlASPkJGKkaf8X7EP52waTT08962JIUdzaO7rtGiFgQeyVIz
	2u/xHX4dLjbS2Zd3LCs+Tkf7bKvWSFi4wrt3x9FPCAH91vjT5z7pVnrfChPR+Cwxfgae87ToIXi
	xjtf61wQuOtQ/OdEIset5CY+cmI1hANvDNxlB/bVUCDthc+HHxC7FXEb5q7KutBrB
X-Gm-Gg: AZFdTZc9iRFKQVu6s4NxKNf/LJEYI6e24TvCdfRxg7jLGKwNHf939lEE4zQec+GIxHv
	XKrhEGdgLiOgGPyqRe3nW7/VHqF8ybN/Y9cP661tW+0XnZjcBW9EFCPCPZwRHkIFCmzMnxNV6YL
	2/QPSZtGkC4Fi8w1VrymbfMpZvRXbih0oWC9Mp2WcEE1UUztWha0VMzIiDyArVx3fwO0f8n/OVq
	1ZlBfXjzYaULyXag7JP8UG2Fw1Lo8Y5v56KgfmiVtYlqSAZ/PH16QJTQV4QnIm2iWjdqCXSeuVK
	p60BUFPsS3RVRZ66lkFFR2Df8ox0P6TYAqZ4DuYXu6bipyCdlV3iz9dtTe/TsrE2X72z546K3n6
	q10w3zGPc5P0YjBZLNLvQBBXNy21xC0MCLQizSpprffKAsUN3d3cCaMHlSaF22+plOKGxrA==
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7380191cf.3.1796807438144;
        Wed, 09 Dec 2026 01:10:38 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7379861cf.3.1796807437621;
        Wed, 09 Dec 2026 01:10:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70d5sm60717566b.23.2026.12.09.01.10.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:10:36 -0800 (PST)
Message-ID: <dae1e4b3-4e07-4b9e-b718-b5220212e6ca@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:10:33 +0100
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
Subject: Re: [PATCH 1/2] remoteproc: qcom: pas: Vote the SDM660 ADSP's power
 domain while it boots
To: fabricioakio@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <lumag@kernel.org>,
        Martin Botka <martin.botka1@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>
References: <20261125-sdm660-adsp-proxy-rail-v1-0-b91784c69623@gmail.com>
 <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: iIZckr2yXez8fWvxzUkad0F9lafNe-dm
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b191b0e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=JrArOcoNHQKtsS5ItqMA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX9ybp5qxtKk4Z
 CL1vo5b8sCu+6fYl4sdOtU2eQ2n7R8qqPDeg4og1R0wTPaYXGn1RcSVkwO623njWbikZvUKq/M4
 FA2f6rYxAtF6DHiiJ/O/Zx59LfTXtDOvb28EqQ6kvbWwsNrYbCCSzKlr+D5pasVqScrU2rGhljb
 WSoLr+29hzeTv1pwOXm10wDJco4pHfTHegjnlfjTEMfKjwqYJ22pajLSXxlT09XYtEQeLY7Gkwv
 Usa4CiMNXauoRCPXepHMu0FfMGfvNNG8+2G/nBPH4JUrw/35uVAdZQ6n5Sf8Wv7iLEGU5kYm65W
 NLWMs0S2f6pJfCLaDl6+A2L/frm9XS2eralM3NQxfjozvIr3uBeSl5DdAirttMbOTWF3uAshS0j
 1yjf7/t9IYWNgm9u+8vdoW2XRNIKTNZDNDHVZEgUNkVJnYJ6GeT8vcjpKs2/sdKgJJOZgrfazeK
 ZVbKsmah/eGpruXg3PA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX1ILlkUBVEo8d
 mBSfO/5mJ4Ku/9nCv+P+Eg+h0H1xF2mT5SsuR+A5tBmXAOKkqSo6CFJPXKOVzRe8Wg0SMoBaYOD
 ilcVYTUx8QZXQrgbS54iz0cahyrNUwM=
X-Proofpoint-GUID: iIZckr2yXez8fWvxzUkad0F9lafNe-dm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090033

On 11/26/26 3:20 AM, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> The SDM660 ADSP uses adsp_resource_init, which names no proxy power
> domain, so the driver votes no rail for the DSP while it boots. On an
> SDM630 phone the first start after boot succeeds without one; after a
> stop, every later start times out waiting for the DSP.
> 
> Use msm8996_adsp_resource, which differs only in voting the "cx" power
> domain until the DSP signals handover.
> 
> Fixes: a0a77028c85a ("remoteproc: q6v5_pas: Add sdm660 ADSP PIL compatible")
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
