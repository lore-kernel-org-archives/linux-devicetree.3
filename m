Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000683;
	b=BVG7R0atyzWbovGkuXcdXuI3mFbD6qJ3dBUbJA54+ylWzpQmUlwEnKmPoxDpYmDATXIs
	 2RCg4DyIgZvnoL1lieQ8IgxcOARRiR3m/66H57+zWEriY/oAGdJfuV7ZZsyz0tPX2Wj4s
	 3Naep67KgVrRv1Xcu32DD86e2cZtreBZeYGc3wxfCkczpPrSz2B6Yh4ssl23axbsS/LEk
	 CQVKWgTtI1geX86QPt0wlxh9Y2+lJMlTBq6R1dWfiyZowjL/OYz7V9UxJ//+zbf+Bq4+D
	 j4H7mc+KohKJoQMV3e6MRwOs1X4NWRyyys2TJC57a3FT53hx1JO6vyY679IepZsNuEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000683;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IJ/BHSeA6n/Jq4z+kVCdBJNCGLn/v0tjN/ppYX3tA9Q=;
	b=zRXv0yiBI37wtKDCveI0vd1e60MTlhXqGnncyLOeyogdRDxEfrCmSafUUK+H8gPY+W8T
	 8Ncc/8dtUarfZ0LuoLDvc8Rh5P0IffGrW2D7qPlVZwwZXgNjW9fz/X1P4VhHVkheAJQH8
	 DJMTj1fsMQh3TNpi3VkkzVzw5+oI0657Bkbr5KA5QEr0ZymurShIkJhYwU4OrLAOiMy3t
	 NNhL6W4qeyG5UhmtS17pLiEtGpRN3kjIWcd9Yo2TwNDNE9gPLVXDGEXU+MTMxqCERwGKu
	 qWg8OtMU2zvHyb1FCCtK2hvcIjid4BlimD1Xzptz59uZm9+S0p+WcI/6FMFwoIpUJMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SajLqjDz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E3AejV+4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E9D606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SajLqjDz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E3AejV+4
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAMY1473768
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:51:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IJ/BHSeA6n/
	Jq4z+kVCdBJNCGLn/v0tjN/ppYX3tA9Q=; b=SajLqjDzFjbAmMXk+q+jGI81QLL
	pyJiLJa4YO008QwLE2LUWuyeDy7DmheFKhlMNUeUsWFcn25+b4XVLE2P1NRaIqCI
	9J7FO/CuiHt9Y0bhhFSRPHEWxnfnjrXhgcTkCYuRyeW3jz/Kuyu6h79HqJSoGa+G
	lJLMczAjYAhkNkT+4yP+feea1JFF6impUdBcMtlCg0B5EJVefIRcN2e8IKsChgOF
	CMaizWgjkP8s6m/BTZ0kYKTbNkGKQLsz5NAu86mF6jwS9WuJCLdilbuySYYsAegl
	YtErh9uBn9TN8ysZwijkDzhDASdv7bkyTqxfJmyY/Flet+AJVZH5GAdoZbQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1pqb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:51:22 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so576412b3a.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000682; x=1797605482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJ/BHSeA6n/Jq4z+kVCdBJNCGLn/v0tjN/ppYX3tA9Q=;
        b=E3AejV+4yFHh194gkVAZxhHgwx/XGzXoFriM0okaIXB9YBwVT1TJcwnY7Xr9lC/+tV
         WI5tbuSoFlL8ZGsQsKh+VTnbkyFdZfJXzKSbqRQD+YYxKkbdo1dpoNp+jb6GcFqOKHuz
         Ie+aOwxP9/80Jv5nunaIU6paMuAmEoIlCDSpMhc9XI6Q6jb2YQqU1y3stLMswjqNzWsy
         6CvbWBH5bKp2UZSfl6M8WChikO+bCvbwd2kTyV/3peNCKkT3Z4RzQrzOMj+f+Rbm1nTJ
         WJXnAskIgqroPptWeHCr+2syxjCbmYjk6MUtU73Z6VqsZnj+/NBhuiliGle7ioyU7mwM
         6goQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000682; x=1797605482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJ/BHSeA6n/Jq4z+kVCdBJNCGLn/v0tjN/ppYX3tA9Q=;
        b=STrEzQ8nGEJ56ygxLEMb6RLTvpq0LgD8ZF90MlGmE8tas4OhwSvrMjS9JQT0A3xvgo
         /AOVy4WSQrNKFMBPdLfcJ9g4mjrtjcdgJ8HFMfzg5oq7TddkoLyrcLErjTysI6B7WvNM
         RDdqST7wx11F/42m6857L/CGpRxUuVDXSrW+Y/a2najhLHBnDh4MiVLgzXWDLxXOpe+3
         eePMQ3kJJerY+uTvRP0nzcKARr4Ya3aGTB5+2tdtbLQsjI+m3LMzzJeu8en72jmjKnY9
         QBw8FmPDf6VXb56Y3TO77oG3oVOnYakd5VD8/kAJsTi6ZZrd+RGa8jgCO1o+CSeRDgbH
         PhwA==
X-Forwarded-Encrypted: i=1; AL+hErFYqNu9fKuAfaMwhPrVs5dimHFM0wjS7+Y+xRmKETqjYaLu7TRY8mXTVYbVR3LNbsjAd18RK4URo6QC@vger.kernel.org
X-Gm-Message-State: AB4q+uHFZxUmSLTKqE0lwg1xGfJorgsPuOtCkY8nAWrTahMbkIVmXEFr
	qhjbGKHtouO685TzWqKmkFnfxWrR+vJdk3wc2l5TpoD+WCii4QGssspLdoy5fdXvhfM5uss/rrj
	69SaxVK9tEnKWoB7uHf1Gafp2seWVdJxR5Qjfcl1YaX2R24+fuWHKjJpxJmSJy/+N
X-Gm-Gg: AZFdTZfAOSBQKjOI4nP53i/yUFNC/8VidsKR9XFYA0i90ojK+Hkgxok3iJHZFfCliC+
	c3d4SBth9Lrfoslh9Xkv6e8PFkX+rp2mpA1N7RAfmp3Pow0t/KgpeciiYbFTxd03/51r3ZOeVE0
	c7xwgsg/u3K5Xas24ddL6Jft6Q8HmY53xlbgRnuk+KVStpL/ss1l3sD8QCoJvNAogr9BfFMnjHN
	ey6999Hq65vnGFs51BC+q0+UH5ugtarunU9uXJZHVTXZ4Rn1aMiNVgovtpqOPZNxBM8uu3Tcn4H
	kmrHZbNit8owIwfNSUAWjxE+CFyq8J2NQatqXl7BPBc/1JfOEM73neIB0vu816xKL/kNDe7+v6U
	5xKltUnycUihwS+YYCKxeNbRFdTiwKfOoQaym4FaQA1ec+49271L3ejWru3SNBxHfx1CG797B4X
	Evq00JT/8HgKn9gUgXMNL4NdvYmm9gkhiG9bRnfUV9w2e8ubCTP7QEaID/
X-Received: by 2002:a05:6a00:4b14:b0:8a0:76ea:36e0 with SMTP id d2e1a72fcca58-8e7c80953fdmr2914226b3a.40.1797000681942;
        Fri, 11 Dec 2026 06:51:21 -0800 (PST)
X-Received: by 2002:a05:6a00:4b14:b0:8a0:76ea:36e0 with SMTP id d2e1a72fcca58-8e7c80953fdmr2914203b3a.40.1797000681332;
        Fri, 11 Dec 2026 06:51:21 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f254cdc3sm1983726b3a.41.2026.12.11.06.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:51:21 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: i2c: Add compatible for Seca SoC
Date: Fri, 11 Dec 2026 20:21:15 +0530
Message-ID: <20261211145115.1256764-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <0439e03884c02c9edbec89132b526aaf8f54ae23.1795517696.git.yadu.mg@oss.qualcomm.com>
References: <0439e03884c02c9edbec89132b526aaf8f54ae23.1795517696.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX2T0SaS+4F4Q1
 caRkpOvmzsr5DodX+zKtzfa1A+u0ApTYMQBsZPaYdjRZxFOj5EZViPHC06MfGe/xF3Gi2tgaKqx
 rnholEsCNnYiGlSZV6dXavoKYlWMYJE=
X-Proofpoint-ORIG-GUID: 9dUkAaIiPdPKyTFQ0RWN1HngdFzjhEgc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX1UdZpXM+X1gu
 fS89IidXvTP600UEEzxcHnXCZKp2Yg7I6d18BFY4Pa6vcsETvTcMo9GYbMVo/5qYvq5zx3x03Nr
 NqCQPG/aRY1BnR/ZFXw5iJqhpE7F61UI6aGjK1NEE+6Xs9IFYNEmXa1sKn09I4x/biEBTxbS0/K
 s1Nn9fBfw/BlV6j0p2kiov6VVjeqIYTWgSvYpnMnsEedFvp5VmbH2XKa2yVvlAc2SkgyhAeSDvd
 TJDqzkwLFpqLVJbdPtfoO738QO/MlHUEpFFivqu3srq5I17x0KDaEX83UORwqdzFoiojvjW4Pkg
 gnrT0zDkjUWBQEtmGjuXRlnvTFokY515ckbIMW1/vYrW5U7Hkakba5A6g8WYjSzx2iKHmo0I79Q
 2vwxxTycOTI/bFWuxTQ/LwyBQ68+3nWh4dxHcRAaCBnlWZAGc1wBwSzbVYEkOPNuagnQbJynJ1R
 ujAHkyNEg8gz1jP/ugQ==
X-Proofpoint-GUID: 9dUkAaIiPdPKyTFQ0RWN1HngdFzjhEgc
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c0dea cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=srThSDHqxuAgB0g8VtwA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059

Superseded by v3, please drop this one:
https://lore.kernel.org/r/4d9ff3459f7a72730278bf299177dba558014a9d.1796843191.git.yadu.mg@oss.qualcomm.com

Yadu
