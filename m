Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985118;
	b=dApJpLuPHnseUiFwdHukquTzbb7E0YBuc7ZBfm523Hflb2OxKQbCH5hKFOsRXVJsqy83
	 t8fpi+5vx/pS0Hb34pNjE2CEgK38a+mKQHkELFq79mHQXmbvIIcKqkVx8thgxq+Ih829A
	 r81G8V8vTCfJVjWFxzZOL+TEWSmugbTPpvkkIOL/jDM8zovYsa1yU2heNMlqUz4s06GnP
	 GxMTQcJyPSKIY8O9TCBo715aOMlvaepB5WAPr8VKOu8BV5S9U4A9tqCe0ENqhsfiXHze3
	 6gQ8r75fyeTO+Xmw27dw6gtBC5ENGy0jC2/C8zp8xoDa6oxjZLodQp9gi38QeRTvWZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
	b=P6rExmOJBrpndtuMOntRZbUNEz8zZf8SGELF1mXbC6wKISKfPU7w2xztrV6MTqfXQ/XR
	 R/xRcNj5SF2Adx7PWIr3OkNeStV4wNvR5R28cUhsrK5m/Pvjtc8d1w3B3KnFGoL0t3OOY
	 DdEEBdGDUAoZ6eD849X++TkVOmfZPGrlVXN5dWclzkjc532Q1dP3hx6GXpNcIaqYYX69C
	 HTVumZEHpJbfw6hRMp0HUa9VHQALDJ16RS5zDckKB3NwqyY3qqbc+B3T4YUBSCm94w8Ym
	 gzzcpDUovM36U7IqcrTrLv+4pfK8bicQdhE7DXgou4u47vLBhVLkJFNywuCzUjOVueA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZpIkTqZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA6D606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DZpIkTqZ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5gH1483843
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=; b=BE7r+ZSgfGQF/6gf
	nQ3XH0DdopR3KEDeG1BJQlh/OBuSE/ZIvhub/hCDU51+amBjsz5lSNwBBv8b/fCp
	vqlKAMYU0i/T20Ke3Q7OxHTpUVchJtv39oHr03N/Rsx/rF4QMq+lbDPWmbzE2esE
	7LRoNbdSAgfCrtmQlbXDkWLe6Qaf1xxtb27cSJIkZbAbNZknAVzKndOW+KijFok3
	NpjhwaanLjHiIv8nOp5stjLDubf8bzIT6B0bftrz8uV9OkZS6SRgL14LpV/NcNGs
	T44qC3kMnmENSET9l2i88jUEydBrUXjuxo7sP/ldbubA89VZrq+f5NlkwdJ7rhGL
	/QaS+w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgvcc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:31:56 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so2397211cf.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985116; x=1797589916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=DZpIkTqZ1fZx19Js07W7Vrt8bWxMDS5pOAzX/0xz+f1gZKheZ/+QV6Gz1SBooSe2LA
         9DjiZ3TX4JURY2aDmF7Beg70vfOQzwoxCsUvJ32nwLYazP4xsov+MQrLc9ZY3jT+uDkJ
         HloEANXdJ4ua7I4SYLPyFDRD41J9J/GshKPHCh7O4hevMNuhrXMi9/1lJdW1bUECC2pA
         TwWNGFCC9KLRLEX7k1HoSc7XAmFbz2QhGra8cGCqoPHXDki7KKj9INpqndOIvMqj9/35
         LbKLCDaWb0CXtXgSrk+nYVsiNoCbGpCIyfIgLBIkEg2j4pvxR0C+5+J7CWNIzwSYq7aF
         onSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985116; x=1797589916;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=Y6ybEZ3/Ckkc7zywuqTLcU3A/RpS8/6283gtV9qdPEA8f2EYE1fMhSWkHPqjM12gep
         JqdnQacRpkroNV0pShES1U/KJ6jSlMj9HYhSsT69vXZGeqx6lBJKcmMbF8vTlCOTDSsY
         mgRj7vccQEGuNge4NZCtP2xZ/4H7ADkq5OUlY3t6KvhmAruSaigC7Frw8xFQ9vr4uZnh
         vLyUYgpC+oXf3IsFlE7LlYnQBNnC9QuEdN6GyqaalKm/WxKoxis1lB2UGOrTk7p8gi7D
         FFboTR3hPRozBk9J2fhY3r3UFFOC/9OK4iVZfJMnqSRn4X1TJpycHA26n/rCt3uaZMcY
         KdBg==
X-Forwarded-Encrypted: i=1; AL+hErFAtNamvIZdKwRasH5nmKvYIJCzbn1OsnFUgIFB3n84x7Qwzu+X4CqAw4chnyiox41KGUBvvKcZkyz9@vger.kernel.org
X-Gm-Message-State: APuU4Z9/tIEUk4DiK1Hn5tpEQ9W6d0xQ4tvu85vidpcZOg007+e4kMQ7
	0gTJqouxhixj0vVbO4wdjOQp8tcRwsK55IyhUg7mJFA9bGhkhDpSMGHH/+psNLLlr7d9IW3UP+R
	ZMeFGpKaR6DnUPmSpYU9dKHbDhXqwK17s0Twn+Zgg0a5I/h+vWyRdCQfNehuojMUJ
X-Gm-Gg: AZFdTZe2WTPOew1HfWqws+aj/DpCkE8rmAealCRBl8rOO7W8xiuOGmobCtGApK/h3cx
	YewmieECX+0itZCUMkn6qSmSZt8jek/eF0DSCiT9wYLLYalhN8i0rjNiYVgHzr/Y2U1blWU7K37
	CfoatvMIqFyXDs4GCbR25mVM96JEyoV9WCTiRvVOJ7ayYV/O7B/jsxXrHb6jVd4V1jRXC/CZCdf
	3ag9JfJPXK1e7mWtfN+KDe94Wa0cJobNqE6HB9A7jPH3Ex0tz/qFXJdKBjd2qoiasZIfDx2A/Om
	zUon4fVvg3S5qhfKTpFewlPSysNK1STIWGgdV+DSgMASIvJXRRhxz/xcldpXBXWi1TTJs+8bIhq
	niloKMO/NrxGc9vbBP6WwpoUIIrCGiYgq+Om2w/62tKEGDoqhFoH4JBr92q1ZrvOg323dGLU=
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950751cf.3.1796985115760;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950101cf.3.1796985115204;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda1d28sm624404a12.13.2026.12.11.02.31.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:31:54 -0800 (PST)
Message-ID: <47579ba0-0048-4549-822d-688b9a8da106@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:31:48 +0100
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
Subject: Re: [PATCH RFC 2/7] bus: mhi: host: pci_generic: add a DT-selected
 flashless SDX55M profile
To: me@dawidwrobel.com, Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Abel Vesa <abelvesa@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Kishore Batta <kishore.batta@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Johan Hovold <johan@kernel.org>,
        Chris Lew <christopher.lew@oss.qualcomm.com>,
        Daniel J Blueman <daniel@quora.org>,
        Sergey Ryazanov
 <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com>
 <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: AVTucLy1UE7QWZh7DgVWTh8rkigKqacG
X-Proofpoint-ORIG-GUID: AVTucLy1UE7QWZh7DgVWTh8rkigKqacG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX0Ucs7NfPBdTW
 5Rk30S5y5H292a9ajFgfNlyENoVyyEiV1t582bnBVjOc68xp0Djd/R07zT8gN3CVwhPRScRuRKm
 HAJDoiMfsJqGdDsOS7vTMBj2oU7RXTyFjZtOxEuyqEycdJ3vU1PQKfCFLOLQwg38rBBIMCEfXLG
 8IXnhWjtDzK4wcNLYyeOGpLGxfawjXEfxt9Ox6yeLyHRXlGAlfiPETdVrKvRCOf6kt7VUxN2xBT
 wKMyeFRV08hrF4IS5cwqqOMmSmnOSicRlfZDGyJ0Tx4YB98xltN/0kGtEwQEP/e9GjCVs2F/73i
 C8ZXapVGRDRLsM+DVhTIr+UUD7cEV4RS/b301iHfONDLsJiiQz7PzjiIm1U/xZBJrQ9BUDMoiFY
 csRwOlrpoE2o/mIw6HjFV88l5EFP3cmmnzD/zCZpcz/JjmHJU3MgTWgtkCVajMv3chvgT3dhKCB
 takaFm6NTrdCwgDjVcg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXyJWx3SAGVayI
 bfQoVXFvTnrEoo/jQQOneWrV+PCKu2dcfl+2WJTwevlPgV7J5riXXcoZYEYG8M7fNKUrm5dBiYF
 nIVAvBL+IwUjj0sHiKn0XQaiGNxgIx4=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd11c cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=br21HGidAAAA:8 a=ALsuQThUxScZ7_nNM8IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=rq5_1Q1BYlbxkLLkNd_B:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

On 12/11/26 2:51 AM, Dawid Wróbel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> Embedded SDX55M modems without flash of their own boot from the host:
> MHI pushes sbl1 over BHI, and SBL then requests the rest of the boot
> chain from the host over Sahara on channels 2/3. These modems report
> the same PCI IDs, including the subsystem pair 17cb:0306/17cb:010c, as
> the on-board SDX55 of the SC8280XP CRD, which boots from its own flash,
> so the PCI ID table alone cannot tell them apart.

Can we not discern them by the fact that the flashless one requests
more images then? (i.e. runtime detection, no dt flag)

Konrad
