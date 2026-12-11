Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989704;
	b=WeIKO7y68eeKxEWbYFNKVFiO2EdkGI+rpIxEdh9UEYIdgc1OfPntyTrOrJQL4TSSZonj
	 kZJkdgbLYeaMiEtJh1NgrQV9gnotfrmZZ4Qo8HBHqGCbvvewc7G4FzxbEVLjXU/79wngm
	 5jC0e6F0X9plVF/zPM0WMmWCW6SStbhgBuV5RPVUb3kGo6vD9fHuozaLxJPyiCV6/9SJB
	 8hRx3D3OC69KGBNXuykB90dwDBt0nG9++jFYlf0FZ6RVFXft55a/UuogKTQsVYN7N0H7Z
	 eQkjsohDx4uevyVgEtgOQdaai6ta7wcp75GtGdvEKBFTNn2nH2P0cP51swAZee9IsIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FkNoBnAXpzZ0JNnvC8WWp6o8oSTVNxUrqpA5HGBI87s=;
	b=cx6dY1r6hfkE0KB1ZDaoOxwN5/S91yn7XsOsHzHl81EjIAmo5nnFaoO9uMucXZToQbBl
	 Cj7Oe9GD4wJ1p9KkT2wlkGiG6kN1A/ag1fK1PMgoI4Sw//5Mao3rUY6DX03qcIl95o13j
	 OOYaR1QCXNdJpW2b27gOGoRd0pw6ECI0sLcvBAWy4PUwJVZE82KKj6GLBnCZ2eWuwGt47
	 UdLucrD/VHiDce4zH7PtQXzK49raLjNcWmhs43QsO+0QznLxkinUmtXjXnmGkpwpjkqZ4
	 Yr9xLMKb/Yc7+xcObhEroFyEDTXHsH08/dZ8s4NKlbwbOyFuc+NaV5ZMAxJEZHS5SsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nTJqurHL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GW1/JfEh";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8909606A330
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8909606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nTJqurHL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GW1/JfEh
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUDb3512945
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:48:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FkNoBnAXpzZ0JNnvC8WWp6o8oSTVNxUrqpA5HGBI87s=; b=nTJqurHLhjCXfSPT
	kHDobHkQuuLsMM1IwMr8apiCJ+2Wi0+6ydWFkSMvYLL9Z7ILRTZ5gUx60P4r0fFX
	73ubb4a+iVDGP1LOHE4PgtYyDo72td2WDvtQbKyQ7eSqbxQgV/mD3OEXrYrwwFzb
	ly69D4+HGuWCGUFm9n/TYF1OAkJMpib7ie5EaiyTmpTT3XLc1Z3wXAt0DpwsbUAA
	r2tSD3a0uMiQ+TRMTk3TBt6FaIsbG19NhnaMGk+7I6sNYja679suELPvLZoQxkvm
	LsN5pEbfn9jUvkqPoBl1a1lWGlup10t6aaJ9FHaLdaFH3n89PuCm9SqGTQMDyAfP
	HE/hcg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdb4dy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:48:22 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923d08a0c21so1074566d6.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 03:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989702; x=1797594502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FkNoBnAXpzZ0JNnvC8WWp6o8oSTVNxUrqpA5HGBI87s=;
        b=GW1/JfEhW1y1yjdr350WAo4JIhmgl0hTd9NG78U789b2c6yed3Iu5LlwGhqhAL0qwX
         EXE6IDaF6rSd/SEv53w1eiRR/aHAzBTGJkPspLDdrVAcIgDxxOV0WvI0glbgaLi07Q+z
         cZfu0CeEWkOvUuFGdjBQorGq3IMFepWF7mnhoJjLS1LckoGSM6iFso9xSUlyIkZdBmW6
         0s2n21ShLvRt1Xvr/3mqOdFR9XBjpLWiUFHjXddS/0UqCmYy1nZCfxzpEiQXvawXr3fj
         qrLOfzj4wE4qhmwjhhha+/P0ybvykYAl+YbKMf4u1iarSg5/U0eO6v9yiR9ZychuqNWp
         konQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989702; x=1797594502;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FkNoBnAXpzZ0JNnvC8WWp6o8oSTVNxUrqpA5HGBI87s=;
        b=xonErWck01w1ZJK0nP6qLsvCaySJ5TwVf19OIvAEMILEuXjnFRMIJpD5nYEpk8fohX
         aekOfhH+Fzser3A+Kxfs/1vjvD32YORJaMjAGaRGwMC/b7Mwc5XBP7Ke1B4C6xeloSdS
         C7tNyJgc8CCtq21huvZz5/DkliA/kh2zlLFmqpotZxaHR3YDPOubkrd2iS2Mb1E0Xdql
         Z16CjeWcQPZI6icrsIkx4ogtSTQ3ASY8X6HytruoxBiNnyoJdFnE8JHPQReQA8OrWIjX
         25Rh4fahmhu9trnwnxP01gx9SyPSHhPh93ZE86AL43XjpbMux1SKuyu/vNzHHSXkjCVJ
         QNJg==
X-Forwarded-Encrypted: i=1; AL+hErGEa8Ek7RdTyqH5bpWneUmJc78VPGcRT0zXe4FFGE+ng3nn6CLaxzASOnblpTAefWHOOCWDcF0EbRIg@vger.kernel.org
X-Gm-Message-State: AB4q+uE40rtGZHmY8enUs5HImHi/MJuQd4puqhdCO2giN2Mg2XtFnp5y
	Lad/zh6D6Xcrs+avNWuZzur5GRVESwvGqye3DYIT0YjuYk61C0GtVQjhnV3NM/OMHIho/CnYNQP
	mhGHlhhCJI4Pn6yG9SA5y8eiCrd/NxckLi+0yb80yD0DWqB9Dbm1lp0snisT3tIXK
X-Gm-Gg: AZFdTZcbdzsR3c5SdVqpENs/cDgTV7tNsXrFSI+iSNfMnQN3rc5u+vheDlkqL8EUHCE
	xV8u1Ab1W2tZfO+XsOiNsFaipENqAi0x6EpoysBqnT1mbhg6M0NM9JbdVbbURnobGefhdyRkRvO
	ANjmBRUX1gJTB37ZUlFzOim3UjlLGhIuBft6SrwOPnUM4qf26c5ChtWurB1BXm+2fPLRJg+vqhB
	vwXqbHLENOBjQDDyJ4tUTs2dmeYgNKhLvcIugA8i+BwkNHOvTwGyPkLPGmOcC5wViWPrqiYxMId
	EqR7rCl5N7ArQiVXa3IcQGNdI8qgWSV0Xx57w7CXm4REM+qReH0HkRPQgncSIqmJc5wgXMDD/TN
	NlZ3FOIs53mM8gtKRiltT8XHD0Q+02IVAzPsUoR7KhIcsXvvO8qLGe8nzsrUoZu/WzBJfwGE=
X-Received: by 2002:a05:6214:238a:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-923e49adeeemr44374316d6.2.1796989702072;
        Fri, 11 Dec 2026 03:48:22 -0800 (PST)
X-Received: by 2002:a05:6214:238a:b0:920:fbaf:9fd7 with SMTP id 6a1803df08f44-923e49adeeemr44373706d6.2.1796989701336;
        Fri, 11 Dec 2026 03:48:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0994fd1sm70618266b.35.2026.12.11.03.48.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:48:20 -0800 (PST)
Message-ID: <4091a7f9-e01f-4160-809d-06b39b5018f7@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:48:18 +0100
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
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for "AD"
 SKUs
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: MTsqtHM5kQyKVaevOhuyHVwLk3WXhVZ7
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1be306 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=RMLNrgB0GX1jaEXqgPUA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: MTsqtHM5kQyKVaevOhuyHVwLk3WXhVZ7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX82cJhyz7DVg2
 Ty2bsT1afymZJ488qMPidaygRZj/uw6hErlRJ8Itw6TqzbiEG74c5AYFiLiauaPHtTHov8mbE2L
 +3Shhr28E9AT7NHU8TtK2KqIFpBMp7DtBAsM6XPRnNOoWJI9BDDh6O+akdUpLGfRs152y4RD/+1
 dLcdgTul85DMAsnWxHjlnqRXhWn6j2qyLxrVfzXSUvqeEyTsB+/nAIduR6RG3ootXsq9TJPEh1Z
 zCi5NQki+w/phBZcKu0DQLTaMdJhdD10MMlpyd1cM+0hy8Bpzt+GmxOSfynxQXRLUTdu7WeFp2z
 DjPmt/nSjaGGTJ2rY3OHMR9hPErLWgb8PyU4dmTLSc84JrXWLaovszkfhwkmlaw1y38ph7MN1/W
 l7+EG2jLfyy9BF8rjSLCZf1kfJoPbranSekOV2Wc9Y8IciNxoC+PnazFOBJiiko65CCDoHo9gmq
 8PSDrFl2201RNns7hxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX2P/T3m8O9D2s
 Y5hQJBeUw6GOZAr0jQf4ET4BJ/zcE2ztIyhKW2tIl/g3ItBVuybr+Tghd0V59emo5JmeDNDqyAp
 WHwmJfSDzugqPjarW1VS0O4jG8TxKm0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110046

On 12/11/26 8:43 AM, Shawn Guo wrote:
> Nord lite SKUs, with code "AD" such as QAM8797P-AD and IQ10800MD-AD,
> have NSP2/3 fused off. Booting them with the full feature DTB results
> in crashes when the kernel tries to bring up the fused-off remoteprocs
> and the NSP2/3 CoreSight nodes.

Is there a QFPROM fuse we can read and deduce the state?

This by the way, is a more common problem since there are various SKUs
of various SoCs where e.g. MDSS or camera are fused off

Konrad
