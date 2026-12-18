Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595953;
	b=zJeHSFkFnFjZ17/VwnsM6GVzGo7SYpLvdI/3t7kEJblkSq/0wEzD1U3t2+S2LO4X+ma+
	 TX4v0EobIaTE63+C9G8iuwQ+hwo8BVjleSl8+PjO3wpOevFgHnCqblDO904YnkYJvkGFE
	 4agdGzXPU2A0H9wmNTLg1SEtDypi60H+CVk7wKgvb3c78/Vuinw15l6HwWkD+8SRjSJls
	 /lOXO8gv8kSsCv9gaGkGVny+Vml1kz7v+jDTAFlJMh/haKpwScI4ZKexkFvIuSE7joTXx
	 hhLj5nxeG3yb72GLZEqa1o9dDktwoVCdaagC2KEYw++LgTFI0DyfYMRM4kwL8hrp3fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=;
	b=imfyZMJm4/LBzN9QepNk5/41IRs/1T/CdD3QpNjVmM9H3qI/5GPjyiIAYZKlA+WXceF7
	 +wepPP0vBrJKrAaimRTcCIToMGcUaEI+VPDjF2o1oiRRf0rVGtIyIDpB4cq3XH0/igGEP
	 QfyMAb6FGy/F6e0o463FTnvJY4bbs1xCQ300FwdXFo29P1c8U6PpRaOj0UYEi5gsa0YcD
	 CO90rZHimcOqEK4A6Ty48oOJKhYNmZw1tHTV8zGJbSOSQaXR2X4tvQhOlcvDzIDgljNwC
	 Ys5JJbv/xhjt412/rvhlS2Zq5k3JiCOPaCfA5a5LLyAs0B2ivnQOtujqaPgGSGk5UqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XojyBbPF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h1Ngg1XZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5980606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5980606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XojyBbPF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h1Ngg1XZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfnmQ3727570
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:12:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=; b=XojyBbPFOk3naXtx
	rTepFGRcigd1pIIhnv2C7zP4wJVm5FtMbq4K27Ra41ERS4eqpQDFGYCVGSe/ujWN
	6FsFEMFNatCa+MJJfisaODNZ4Fx3tKHOctzl3SEPqcFcq/1bsXbZ3uW/GPhEoSyn
	y8H11CjQwJfRJIAGUO4NSJXlDUqn26z5cVM0eYyMDXLxnkKpIuLHKDWYAJXQqHch
	5OqWpOo23q/f6QCtGXuirZrwpdX9KK0+NpWE5GckasvoZV7zWqA/jxzMiFV7ijQY
	SzO9+aaxyhqfC90J/Q/zk4m3M/OnLbHuF/9a4Q6bnJ5g900btrbGG7fAubXWfqDl
	E8lWMQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9cry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:12:31 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94cb06009daso33148585a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595951; x=1798200751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=;
        b=h1Ngg1XZvMG8MvntgoyCF9WMerhMSmv6LQW/6i4vnaTm/0sWSSvprjYBDBL4uILPih
         XiWWOHCMSGVXJBlFPuR+dFJyUtwI0CQuNic+55Jf5c5y3kKNRY5+ESNYG5IJOhKINyLK
         VB0XQWvRhPGzWKsb+Cwt5jo7/Z/Zp7HnB20IorAy8USCyDXzINzmlnKhzb16SAC+1ssp
         rH3WEiaA1S64ohhSW6buY4lDlZcKZrKaBWo4OExL/odI8AQpqgSNAoAcU+RXYfeOUbwf
         e9WjFTP/1oRdSetctd7EBMOhG//2Dh3RFl+mcvP+ZMtiw6AfO5oGD/j6kNJdFiedUTly
         /+yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595951; x=1798200751;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BY6ViNaNqfhX84zNdNYzcM41g7FkP7ARjyaY0TcLpdA=;
        b=UhLeJVWs6/SDVQMoC1sly3ECpbz4M5zFrIPqV5o328USbbp9BehQkhMHq7tUs5q0Gl
         PrVpVHWQ5g+rMe3JP8t6PbrYO5oTw8Nr1WnSkBAfOBPp4o+7XcEFUyX8om+DDCZphgv+
         7b/znDA6eph1wFVergO6VAJVjVdbwMQDnjwBM1w0IqMbPNGMLRRGQhUW75hddzWEfUus
         CHhFMucd7LWz/BeMvNOlUyM+ub1arHIkH+LSjyFcrn0aK7sr1YKiYNUK7Hb9NYEmdQR+
         nTE+uwsLfDYTgmUEfeuNVXGlBmtWQu8v/cI85DjYGa7SFIdjq77mex0ldDBk/oSsBH1k
         Q2zQ==
X-Forwarded-Encrypted: i=1; AL+hErHqOScQ+Mcbjp9RPix5yN17p1Y8DlabtQnh5lTX6wt6KKEMNW6mjw+fkI3Vs8AO1hB6i7cNPZuZQaud@vger.kernel.org
X-Gm-Message-State: AB4q+uE0RZaVASOWyJLmyJ9mmej9cfcb201gkDkxV7rS4iLl81oXMYqP
	IpTNyfHDf+McJUWE15Cs1K+P+OSKC027CjaGnFB6Lj7x1KvtRaSr3RGhFTQ5bHA5EfzYnCZu5Hr
	W/iIomDgeqc+TPtvreibdnze72RtXR0XZhdU/ns9C3kkNRwSxInDCUYJugQgqZWMK
X-Gm-Gg: AZFdTZeyGwNZ5oSKtHaLFY5dkv0PCMf3s99ak+oP9QFGZIicjLyZegymSPXgXocqjlT
	E7bBnMj8L9NPk7+cTs4dkGWbpwsQIEoozSR0szwCXf9sqky/mmr6VfMdXcSY7VLlnapAyatX0AB
	Hx71nA5XGTZhzrRIt0LGCzwfAUx8hxyMdcPYUMU3wN7iuLItvfkdAomMUnVC5DYQ9Zvgg8jNzUL
	QHRG9yyanUIbYXfDo2mZ2MoyAtYtIzVpEDMBgtJto4TT5BprpDLYOMKRjpeANnzyGX8C6kUTjTy
	faWprig2dLFfhzlkuyK4dHLpkH7z5gqNKH2dFvVc88gjjhdcn5RPfSoXvvjYuJXIrB2CP5sZ88/
	Xmja5BHYRo/CLuwYskMtgK4IY4iblSrpERPJ8791oTs0UQ0K0blwNHHKrwSDv+aF5l8kPFq1Tjz
	n1L3BCQw==
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr885681085a.0.1797595950802;
        Fri, 18 Dec 2026 04:12:30 -0800 (PST)
X-Received: by 2002:a05:620a:a52:b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94f0c3d282emr885677685a.0.1797595950253;
        Fri, 18 Dec 2026 04:12:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0c13sm259184366b.63.2026.12.18.04.12.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:12:29 -0800 (PST)
Message-ID: <ee88a3aa-f6b3-41a5-8f8d-8690f7f8a28c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:12:27 +0100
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
Subject: Re: [PATCH v4 2/2] pinctrl: qcom: Add Camano pinctrl driver
To: Aditya Choudhury <mail@inferno0230.in>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
 <20261218-camano-pinctrl-v4-2-11a73b40a6b7@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-camano-pinctrl-v4-2-11a73b40a6b7@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX5rLndIgHBlG2
 X1kcVyuZcsbXMEBVg/NQBg2z4AvJ9z/nBEvFbefU5bfL1NyNLeJS1zUgeCc5ThfNjTyMeP0ewn8
 NigN2iwf7xXfdwM8CSNPXWE83F0NGHm/MIDnhkS6lwMMrjKGdseIMGM5Fc1K715IethlRemQmGM
 73yxr76D3DgK9eaBn9G3BYk6nTalaavFNTkBwAF130XgP2hXOMOLGL3bGIfxcB83I2ZYdiBC3xh
 EAeeu9RZipYp1w61AI2som00Uqgzb6A1PMo2/dO7/SDCwZL+rDueY3VLLc3XbPQLrZxD3Xyi4MJ
 sXpqemQ6XgYHp8pfMBRR/G0CGle2FnZmEPXicE7IchIMZ2OU82qFW3U9GQ84219ME3TYJ4z7X+6
 RNqrxTdzgF+p3dLrBSNROMGQLBa/yug9f4IBK5plbmpCy6vti667C8CFtZz//Tqz+pbYhx8V1NL
 h9ONw1wMFVK03SATOzQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b25232f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=xnrgZaW6P_KsM2KU5EUA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: rq23vcRq_UquwDmbRHN4MurKgGfJxBVS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OCBTYWx0ZWRfX3Js1BQeoltiV
 TQVFSBHdiOs/GiTIIhQHf+y2+4+k7lCiAFTuqJ3soniiODjvyDGaQpyV7IYaYYCE0rtXbQbROMa
 ik4FwJ7E+HryJiC4KJ/hjH0sBMzyYeo=
X-Proofpoint-GUID: rq23vcRq_UquwDmbRHN4MurKgGfJxBVS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180048

On 12/18/26 1:01 PM, Aditya Choudhury wrote:
> Add pinctrl driver for TLMM block found in the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
