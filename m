Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251907;
	b=m0crt7xokUKQEPwo8MlGTMr7VAITDaRxFfj5FaQL2UVGZZ23MuLyTOknhBi/leCwEFDv
	 nw5+F6Audr4GHadXdemVBsTJRKXdrp3/jZNSrVAuKGjiisVr5YJgZAR1IFDpZ7TwA9PGy
	 nBv3flclmavbSe/K4p+sAno38rA6xorXjmiDqV2sHEGiQcV3lpQ1z55LHHgkrheOQQlOb
	 2MD6Hw1X6t59lRZiAR9UPn/9+V6P06zUD09/geTkjezwri8hqDfYjBGOeUvRG9g2gGhym
	 +MqhS546GB/wRIVeVe0Acp8C7k8qB0W0DczEl2n0ctXft6wU8/G0Kb607f9QEwLpLig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bJO0SKCtF5qAZcjqtZFgiNdhbUWeW8C9/zLOkdO/mSk=;
	b=OKoi3QFNuDpbcRj31hTm92VzrvvF6BtqTe0T2NGrr6pHi6qCCU3re6H59xax8cGok94g
	 o4g9qXDJvsAwojo2ZElFw+BgpH8ojwxSLlCNhhVWvfa8pdm7nk/BdkAID8sl7P4zRdMGK
	 YqwqptuGa5N1vQQIMHPZ5E+z8psXwVtFlW60au/UEuu/vwkSC5LVgpfQSD+sKGZsLj9rF
	 +eQnJP1ZrTxNQI6S94jAcg9i9rZePzuD8giUHYUc6XcRIZ1KMSvV6JMk95DXSJZ3YE0DX
	 7ZejNhASfRwMhAVUqdIpeDxmx18Aq3VgMoHOalJ7YX9mbFp5Kg8Flo/CcjdgeQFq5sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnlAM1BR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jR5+poqp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE88606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE88606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnlAM1BR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jR5+poqp
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJ3R1079066
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:38:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bJO0SKCtF5qAZcjqtZFgiNdh
	bUWeW8C9/zLOkdO/mSk=; b=cnlAM1BRISKV5fuJEy9N79+H05aNS7U8SnFmFTmT
	QrLdZ+p2yYm1N1cteX0XKCxSwcrg3RdFjfIdKHDbeT22cZzI7DqDWLabYOD5uN5R
	voWkJeJey/bAJHrYg9mjQTQgx2csVoGOqii/w1vAzdg9VQRGJI4CwTtsD2Lwa+Y/
	/xrBoTonJnaaUWAT+xrnlNW6ppZ5GpMfRLzYrVXHGWDakRpZI5yvDC0M0veBVJzm
	i3MCBjng1UxGl/3rvz+ywZ3NWMMUdVG4pEqOw33nUnpb4CrHWce/vZYAziMr9YnS
	7XiPNOIQw/o9/ELdnXwVK5/18L9BEWCtitQAnuyXemzqlQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grab6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:38:26 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536720195ebso59426701cf.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251906; x=1797856706; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bJO0SKCtF5qAZcjqtZFgiNdhbUWeW8C9/zLOkdO/mSk=;
        b=jR5+poqp5ipjFSTVzUuvIW8vUpLA6JC9wjXcdHt7Ifroruac6t3REXftiUO5iMQDKl
         Ekdx/FeRr38RVYxGIdCzftABDfyAGZKRkg6JuezIAILEAEja1FT6e2kS7zXtPhw25yRW
         LQLaLEHzn+8d844KGKn5GDzCyWRYppJJdvQIzfpX5Hn3VT986fAEsWt9xgWkrk22ACc+
         8oFsNJ3OIXWz/Zc8K1IMOw6zpyTnuHxUsb/ToPGVi0/VZf5FJyvNktFiVmInt2Cus9th
         VeIbpFY4EnYVhBl8hv+GUO4mpdNxGuquvkhErS7HlCK8Oitwztl3awjrF7nvmhQE/efP
         NehA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251906; x=1797856706;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bJO0SKCtF5qAZcjqtZFgiNdhbUWeW8C9/zLOkdO/mSk=;
        b=OdkZDJyGBJf36RSEWJG+o1BrzXixJ6vXp5AjnpkUcbLpGrsnE9fs5197vDLN+XePdG
         hoMyBvSqeBpvw/g4OAE+KyeT3rqSIUYGFDOWOygOH8diLKwlU1x8D12QRHyTyt/TZAiE
         VtTJmlyrI+jPgKbxg+A4/RQEootlj7bfsqD1SEFRrt3NaL/L1mLAzATNNosh1jhtbJ/N
         uiuF0v/yjYZ9YNnD6iOnBK/NeQpeX0ZBBz5BQeSDpBQJ5Fad0l+ROzRHdtsUFATuPf/p
         3IgZyuwI4KSuNUWxsEYUH/4DwaSvOygS+Llt4nSwG0CxNoD3oZKxttvgfvO3Ixrqp6Bz
         XL2w==
X-Forwarded-Encrypted: i=1; AL+hErH+tfg8Gsl3ye+ZBwHsHWJfRlewxk28ey8WQUHVMzQS0/JXmqaPLEde+1N6PmqRTecDBS487kG2hSAm@vger.kernel.org
X-Gm-Message-State: APuU4Z/3nlXjKgBezb5BBwx2auybZicyQv8qKwvRBoBOw7dJ0U9PM4tz
	wP3b01nh+zimRqHGyYKd/429N2gn7Ki/uUl8xz+lLSGZMmFGD0IA32ETAmCO/BbyrBSvzf7w7dC
	8XfRJEtbJvMp777Ph3pPkQBYOgGIRcw4V+obd0HgBSJ4YQ0dm44DEy7mbHQbqxiiT
X-Gm-Gg: AZFdTZfv5ZFo4HyLd92Hy0y26+652HGwrK9I8ztu3999VTOOe6CWq3Edh5CEP28RAWG
	toFAiSFDl0ifqTIFwiRfKzjCvnPgV+j312qBPPCQefqfyzWMNtnGemN/yUaq2JsEPoL/7RYhSkW
	IHmsvLxABgdSabjahNQpcMqYD3wJGmKIbOs8HJCRfyOOkBY2hLPBtZ6k+FSh0t+EF6N2al7RXIe
	fV5WH2undJobUJjj/GH8uXZ2hGPnJ3/jz+fJfJMGWMp2MmM0mIs6VV2bR+ah3s7sw+GBiaDhN5r
	9mZXl0Kln6snu4Ol7gM0j6lFBiQRfuJ4VLTGP9gBg2N+TVTP1VWO9NuMXr1beppB0HByuGJZexe
	VLa1atZT+vVjT3uvHAmoSIvsmbdX68kqBUIvipGsibO/8ZOo7mq0amOXkZTdpPvNKvP0Ar/l5
X-Received: by 2002:ac8:5e51:0:b0:55e:2f20:a993 with SMTP id d75a77b69052e-55ea9dfbf2emr132025361cf.49.1797251905670;
        Mon, 14 Dec 2026 04:38:25 -0800 (PST)
X-Received: by 2002:ac8:5e51:0:b0:55e:2f20:a993 with SMTP id d75a77b69052e-55ea9dfbf2emr132025101cf.49.1797251905078;
        Mon, 14 Dec 2026 04:38:25 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b684dsm172491466b.50.2026.12.14.04.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:38:24 -0800 (PST)
Date: Mon, 14 Dec 2026 14:38:22 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 12/14] arm64: dts: qcom: sm8650: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <ccys442bc6nhn264e2x26ekhdbe2kgfrxrw4tjkuyrpfbf5eje@e5p6pdfjtlrn>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX7Lx11um4dhqX
 foiYP7qVriI+OaXme7t2F/EiCRTpCmLLVPM9FB4NKwqgiirB8Q5r3ImDdZLWwxA7njNm+XbPZmi
 J2BWchISaUx4wTN4onOSlltQvcQaKC+145g3JF9BtFgycKta9YRK30GZr+E9eVPkcOKZcImZkKG
 h1sR5RcYpwnp/LvElI/VCTYBSzUk1QLpZEmFfAN2/s7vwXTvWwPcbmn/j4QuJifqJsJoMEFY0u6
 Ko3VHawc8ztvH5hudja6IoDaP+F48mPTvN9jL8mVBJhZ9rjqc1vv4ed8cBi1QQL1hJoDz4Nlyen
 jQhRc+uC8INV77NSriKRI9umYghEGSnUrxEhS5cEbUHdyPFasXyC9Hp3kWhxvUL+x5vegOtbDoV
 riI1A3lCe7jej85gybWMkxUfS/EO94ZoTXcdFdw+V1KxMugA1pliCXi/y8qfoncEXTg7CLUER8s
 LuOidWKzVKxNiqb2rnA==
X-Proofpoint-GUID: uxKadiVH0CKuBv3ZmMc6huz-goWdn_mE
X-Proofpoint-ORIG-GUID: uxKadiVH0CKuBv3ZmMc6huz-goWdn_mE
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fe342 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=S5PiqWD8mzybs5rDPlMA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX42+RVEjjHo9I
 4qH0CwM66WMqp1mRMb2k+GIdwjcvW95gScg6ISVjP93ilXT1ClCu+mc/Mvqe3/WkmllIepf4sHA
 Lo67ZV3AcqC1wEUtzm78VdU4aMCVrTU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:39, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: ff2b76ae689b ("arm64: dts: qcom: sm8650: Fix CDSP context banks unit addresses")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
