Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871858;
	b=IrFjVMChgSbaS5WS3Nn5xggsTWdchGC7qzKgIiTCxUEgJJS0JVb2LPyVx6kZFynfq8G9
	 +oyCiL21lp49EWmMqJ6ldfKVzUV9afrRRSaFTDG0NjEM/2SPi2QIMgtk8ScMTJXFeQmTA
	 frUoXidTT7Zcbq3Vo3yPpj725L2ijtOHJ1Y8VCHC0p9aJoTwE2e9wGXbuzNF+Go8w7Z/M
	 v5l8aoVC17FZPePSfySTszT8knX+fY7/Yc4PNfF+UCspMcZkQtHoLA7mhz80/v8qmyMed
	 orrdbNKd0PHmkH3eux3wKALcbbbSUKgfN6WsGNbUDVklKbYG4lren4GtEuIWI3j9WYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871858;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7MUSK+1ZtHQBVcAeM+sXcRPINByoKBv9XUKFYC/5rXs=;
	b=K9I68+mVZPeljOyqZsNAgR5mfjDXheMOnnJuFQllyHOyIDHFQH9igJTA8/DnfaWVBfov
	 8W63xkKGkqpwUDXKZvxkhQDtZJd5JS1oZ0hETgFhxbso0xtf8adPBwQeI/rMbwokMpkB/
	 Bu/fls3Te1MH5K3hZ3ufM1j9mF6C6Z3KcEDkkkHONSCsxaA3p97/s60RLAT3RuXc1nsUq
	 gYlT+7YSJA4X14w3LrgVosNOBQVEs+bJz0qb/I6my7yG9PgyjGgcmg93e3JI5owI5LXKL
	 tUnRQlCABwtHjhSVKNmlU6WkEpeixNi4PvNDM9PDqxaDfvC7P2k1pU/0lRkidsEsCDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ygac4Inh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C5vkThAW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5B9606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D5B9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ygac4Inh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C5vkThAW
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9J57nl1658565
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:04:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=7MUSK+1ZtHQBVcAeM+sXcRPINByoKBv9XUK
	FYC/5rXs=; b=Ygac4Inhu3CSw9T/5l8IJ0tD4Iz5tK7eZlMEjIyVFzFMByCUZWQ
	u5s4HXqGDy9po/Y9a3pbu1kNU3soUP4EqLBUzoJtapCaZ0OFnKi1CGKOMWxG2tdl
	psy9R4XvF6g3ybSofCpHW9mem9r8CiuF1m9LtOMrzg2qMtP6Q+Pq2XO0WF4xlkuS
	l7x53G/lD1IVEwQcpXfMFY3u+mIEMWVTN5kFRHthc23D5ySIs/Th0uFv35QpeDcd
	zCRFJBYD80ec/230J/3n7+PtcTBxpRv8fKMQg4tCCd3VL+QPzhzt5lY3yFYTPmch
	1SOJWrKyNiCLWOvIJH0RORJmh8uMr9tHOwQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xvaw7q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:04:16 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-382af5cfc58so4458688eec.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 19:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796871855; x=1797476655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7MUSK+1ZtHQBVcAeM+sXcRPINByoKBv9XUKFYC/5rXs=;
        b=C5vkThAWZNz6IUf38dcwOkr29DzjShCFqfXNDp9zTPjyJgDyKYvcKYVY9K06jVmd5j
         JB8EDIFqfpl9AopGRHilcNhXsAVYlKaLAsEIAhMwx/TCNtgcoSGePRDIAgf2vSlBBdu9
         2xwk8sqguC785yCHrCeV1Jau38rvC/Mz64oRKrPyRW6opRUb0HY6K7VkV9XjDTa85QC6
         gD2c9PcO5gOkRa1uKMRAeezQ0Fe8Kh8/aracyN9Rsy8fJzqpRwhfgWYe1LfRw0i3K6Bm
         /9Ggk8rpW9ErH5qN8lJkG7OD7fVnU2BMcxukBZQLfk9oPb5FUGmudwldcvL4FrFqhFZ9
         qnPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871855; x=1797476655;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7MUSK+1ZtHQBVcAeM+sXcRPINByoKBv9XUKFYC/5rXs=;
        b=uxRPZJBCxviLPJ1l2uliOQA90g1DPyWLKsW8MwU7SaGh3uqtOK0zFLUcTBQru0o+KR
         E3JELjIqSCJGnph0wI0uUkZsPv6bRvVMA1rEjn2CPvwr0rIJJ3d8BMD0AyUo2XYbfwic
         VKNDqYG2YCL/03c12Rw9H1iNyFv1CO7PxyLN1enF7dtbFLXsin1jcN3Z8SGTne1rW5No
         hS6frWNz/UyUfGD/sILhV9lW+gQhKVF1rWykiFkz4/3TuC5T3Gv0L9snk+rJAJSgGX1+
         y7jdiR8TEf5J2YLTnlokzu9krEQEzS8PvWnvHIaozRg7oIu95umOKbyP0JMFOESYjKB1
         6K5g==
X-Forwarded-Encrypted: i=1; AL+hErHe5EDBB1KYT6Wldp1aVustxJ0/OkYQLSLO8vazzTSTSENkXexMe9U0ZqfU6dUe4fqBrTi6sDzNNxAT@vger.kernel.org
X-Gm-Message-State: AB4q+uHF3j6xYSZdEJwnrDc6dWP7hNBOj6NB5ARx2NeOeevp95RecVOE
	eMugzTFU+oUzKw5MFOGeGJe8JB5mP8jB93wh4be6yiZeHkMWuLjVovLqqHRSMSphuQCJsJ5fLvK
	GXtRo+arKQFKFfQQaSU7KZIprkotqBL/WZdZ/3PNEszeIhSaYKfhrKcXsYCJxqWDm
X-Gm-Gg: AZFdTZc3L93N679CHUlXnwqgW8kZWKt8laLhnEfafZG7X8jXvmNs0e7YO/jTsjciyod
	Ur0FjiWxqhwh+l+6BISBV2tZupktYN5jFT+aTbJk7Lf6OxrSpNm9cqOv3qz7o/EIbZjxKC5ThlT
	y9gpc2ahxSGd30iNl1vh+HWT8ogxZN7EkVeszk22gawj5Gw4lhqwPmj41JSRZTJ63fDm2UqEUFk
	+yduB0qJyuBO65///4NQubz2yKt3Q/DUGpYwO626Ho/usILtzPJaV6zAc9Ms9yb2dV9b1itxpdt
	2HsYe5qILMr0ugNjV2WytdHMLmXyOH2PDFQys2LHqoNXB1f5jyiaZv+AysyOCqU9uhRqUFXGbAp
	7fdw6pTixWi7jMx/SzrgezsntiCZtgDzbSsF0KgQklF0yhIXz13g4Uv2j5PmnydOXkhQusAIdJh
	XIByjCoXjV6K6AjIvAwmRmWTFJl6Pl2fXk
X-Received: by 2002:a05:693c:20c3:10b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389bc2bbd68mr4042392eec.0.1796871855455;
        Wed, 09 Dec 2026 19:04:15 -0800 (PST)
X-Received: by 2002:a05:693c:20c3:10b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389bc2bbd68mr4042373eec.0.1796871854930;
        Wed, 09 Dec 2026 19:04:14 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm28560747eec.3.2026.12.09.19.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:04:14 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 0/2] soc: qcom: socinfo: Fix SA8797P and add IQ10800MD SoC IDs
Date: Thu, 10 Dec 2026 11:03:56 +0800
Message-ID: <20261210030358.754233-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX+SP9T5w9tDBv
 qG9TPvadVISgu8NLBcvOAOQfgKWsJwVxDY/jdUmye477h336LyVr0Of9/8G9DtHFIHQNzdYqd2v
 VK6Rn0iUZKVu/3DIJCroorjVzjASioA=
X-Proofpoint-ORIG-GUID: myAQkjoeGHtaasbqRf2iJCDnFPs7sL3X
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b1a16b0 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hsUIZ0zCI9tBNbYca6oA:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: myAQkjoeGHtaasbqRf2iJCDnFPs7sL3X
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMSBTYWx0ZWRfX/Zjv1TEXet7l
 8drkAA/Mxvs5KG3cSv0o8G/dA5Hjv5JsgopJHTj7XWiA/tChvYStDPvw0UZZZOiMSeLUdkOHVm9
 f/ON/YjredAcC0dVrmZ3p+6sla7UGF5bH+Vxwb27P7j+IhlY4keC+uyDX9zVXDR4qBRN6P3JcqX
 2QnalrZvSksdPzF8RvQWnebpDV47xJIHTrlkuDnUu3AtfJ8fW95MaMEueEKhb8TCj5SpwEtwaiJ
 AoEehMo0nNZL9b8XZRoG/VWSXH5ciRvi8+YdvGdZueIy1MOIuNOAkSl4YvJSoNG26W8uyfqpgXW
 UzUxGwL5q9NnbsCUcyKpIfvnSUQgAOIARCV3h0OyoLto79yVImUSSAHvLhX9PSjQ4XzNJuS/ZJ4
 2NqahUmcb/BTnCEI5CLpCzj/kjj05sxTOO3KLqtAJMtbrZTAJmjrJNg4UY7yXs7DM7TK9Ot8p4L
 4FJmXVzL62mhExJCXbg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100011

The Qualcomm Nord (NordAU) SoC ships in several SKUs, each reporting
its own SoC ID through SMEM:

  - SA8797P    648  default chip info variant of the family
  - QAM8x97P   690  Snapdragon Ride modules (QAM8797P/QAM8397P)
  - IQ10800MD  798  Dragonwing Robotics module, e.g. on IQ10 RRD

SoC ID 690 was added as SA8797P, but that ID actually belongs to the
QAM8797P/QAM8397P modules, while SA8797P is 648. As a result, boards
with these modules report a misleading "SA8797P" as machine in
/sys/devices/soc0.

Patch 1 corrects QCOM_ID_SA8797P to 648 and adds QCOM_ID_QAM8797P for
690. As 690 is shared by QAM8797P and QAM8397P, socinfo names it
"QAM8x97P" to cover both.

Patch 2 adds SoC ID for IQ10800MD.

Changes in v2:
- Rebase on next-20261207 where Krzysztof's cleanup [1] landed
- Merge the IQ10800MD commit message into a single paragraph (Krzysztof)
- Link to v1: https://lore.kernel.org/r/20261114133304.989635-1-shengchao.guo@oss.qualcomm.com

[1] https://lore.kernel.org/r/20261123-qcom-socinfo-id-dt-bindings-v2-0-4504c1ce869a@oss.qualcomm.com

Shawn Guo (2):
  soc: qcom: socinfo: Correct SoC ID for Nord SA8797P
  soc: qcom: socinfo: Add SoC ID for IQ10800MD

 drivers/soc/qcom/socinfo.c       | 4 +++-
 include/linux/soc/qcom/socinfo.h | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

-- 
2.43.0

