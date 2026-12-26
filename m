Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316464;
	b=ToJwFQNaXBmUXtrlZWuBP27siSbXjRVyHFNo31/RdOmdsxW43EaMm65T/wP0TlIX1Ykt
	 dFaeVW69nlFlcZIRgBxDgDc0j74y0hfwWDizi8ugBFn9TLyR82NsAXEDQ/VoUKoyrSUf5
	 cWYKU4RyMxOfZ4s02kGxPviJQOW7WY5g0O3DH3cnum9V2rwY4kjaFdK5I9nTOfh47Qabx
	 /Z+mWgVJVcsQxEGDAn2WB7UcMlbJLSIvj+NRq4pwX4a1g/HrWzjz9ZxSyI3A8Ydiiq0bd
	 ftAU7ekkg6TbxQTe86JvZMhkMDRVVG/kbJrF/1WCMcDLZtf6ZuDxD2pXvOFnV2QB3ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5JRq3hbs5yYIZyG5/Y1H6qjrlaven2OWiccwkND+wNA=;
	b=M5SPgr6f8ZqPUzzxhCYJupVZEciVkQQ/MJD1YDAEm3TMjsLQHjl2CHdA3dtS0GIQSwC1
	 FqdbzGiUH0YYiRrID40v0QlZrH49ou26wG60SkPxg/jZYMaFShmxo5t879ydDApIyxCVi
	 JgM2Z6cERu0ZN+0s/vTRjEMxLzL59QkCvEJzUgv+/FHGGFlvtxchcSV6H69nqpVQOkYFi
	 MkTINQoqC50GIqFZ+VeEkBBYogeXx/ntT+qEwDV5sUOLAMW0NHp7b6cXmlvYW2r0TwQO3
	 Hn7T5ITVQKGySBCAAxYXEnwgJVRhZeRoW8JpY+U41dBo424jupkPg95p1q0nrbnz7PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rw9ilE9I;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cJ6J+EVK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8995606A321
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8995606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rw9ilE9I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cJ6J+EVK
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGwWxr3647557
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:21:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5JRq3hbs5yYIZyG5/Y1H6qjrlaven2OWiccwkND+wNA=; b=Rw9ilE9IHweEF9Ra
	OJxHWMxiBwoBe8FirmJ0DuUCa2b/eLEs7lFc4wb+HmzwXO2tU4KkpLnw8eNincxb
	NgpJpIu9qBQiWWj5fYFDDd+8xVeHrgUKM/S8/Xa+GFoqXOUDrGF4krqmnzHkIDFh
	AnFsyLD7M1MM2waQBM6xI9RNU+2tHsWBGb7jBR/c/lxvwz3LBWYTCGFDqBFZLWO1
	n0rAgWIqHDhVz9Xacfb9d6k1EnPPBpaufqdt4Btswhr6cWGE1dsn6FWG5Few3l9/
	sqy8edLhasl5/X0LqbxTw6ko+Ix3UdBb0FYYAp3x3YBmuMQvZc51d6gvdXqJMDiz
	GiRYBw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55yhc3u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 20:21:02 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so865395385a.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 12:21:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798316462; x=1798921262; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5JRq3hbs5yYIZyG5/Y1H6qjrlaven2OWiccwkND+wNA=;
        b=cJ6J+EVK3ygYpYhAkdNhueOOx+66tjXoezthWKWuZb40xeL7tSKkkhPnwtBM6LeQxG
         xAoRHuGZjTf3t0V0HyxYu4ItDdgd1L4ZdXP48wk+JEJHCSLfBxPs30EsLFeZ/kHiA+Ab
         xhs90WlWhmCE8PYE6HAYpQNEkrPufhLadas6sxvpBvUlOVizrV37XG2yW9gCjlQmSlhu
         hfkWptMy9RqncHJXmhAHYyZomraCZ60rFXVgYMByexAjoyGO7Jhp9as911oqV+el3Xw8
         vhVRqHnLSaNblLUh7YYRd+RLJnBy0feyigUzl5Hiv5tYtzpdLI6FCTIn7XNWf79Ip2wu
         Onxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316462; x=1798921262;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5JRq3hbs5yYIZyG5/Y1H6qjrlaven2OWiccwkND+wNA=;
        b=oFGWw7ymCl3Vx3sezAJ/pKEdAnGoHQz2fS0wqBXl+xD0QkVL9IxHe+GM6qif8g9+Ue
         7bhH51aSVbEM2EZjYT6YhqgzS1amE0T/X3OnK79rvI772rNPrdFvDhMZa3I+7rGffqNM
         rKgt/4S/Ri69GO+rv7Kyupdp34IxiEqZjL6gsUHpjIUoBT/N/zreT4rMTz09OUxhRbZt
         5avRMhITcRBrQS6MZkkIXImUc2ITDkyo5I/2Cp5wr6x7qd9sRLlAuuwv5w/5NInvyx9c
         oFuEtiWTFvQ8iHKIF8ZPzrXtcCLKKRlloH06IJXhVJU+KVgLqAaXtkUXmvU1/rX5yrz5
         3CDw==
X-Forwarded-Encrypted: i=1; AL+hErEMPeYhfR7z21EUtr/Luoovl7UZOH2x+Qrn3QICqpgVuPADItPtfRzWD8/vBEuCZtviPRNTXW63rXVZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGpheYnxBGFE9AFyiRW1IkcG3zcsGf09t5cFmSB8gpfru3A/YBC
	DRFjJQ0LYu/pwumeJ572HMZZrBS3UWL7/ESQMTXxgnDOEmQH1e5Mlg7t3QSVTypSfOY/716PVgn
	wNJE9BRDIbjvzJaywwxWUFiXDDRMSb1KnajL1xPI384i1MFOK2ap+uWtMsw3X3e5R
X-Gm-Gg: AZFdTZeaF5x4moQJR7NZlM6MOEbKMskZhU7W28f7wyyu5gx7piFkzRbK52y1o0tL8r4
	rYM38OCnrVuQTNnK98SDznBuS7XkgLLIAuowb5+XNGVOSHWqlVO1WsgfOIZlAbwE5kFeeQZOyQV
	JFCYI+qSAVVb2SO48I2moWlRFrHjEvWXH0lFVyE1H32Ftuxd89Am+g+jhuBpAvc//D1f3GHrHWd
	kKzuwiaYvf7dlxs6bHFo4gUGC6md92yoeircvkJQFtwgLTBbTwZ6+J3aOUXd5sxGGMKyt6cTrFA
	Yv+t2DayjKhl+HV6+nMibGNgPrWbKDfJBeIW3cFuR6aFcTutoGU10yG/NnN/xS8QBd5NxZrofnH
	G61hCOGHmz277F9avkd0y4W6TMaV4rmlD5Z431PNDrCTHXjZxvmT7v8OZwvN8rHdf3tqaFcN79T
	5yXX7D5IpKYCxW3HsXOd30MWCLVTMOvwZRxc5ovr49I4ys+In/PDwdr+6yHHmnz5dashGgUoNC
X-Received: by 2002:a05:620a:199e:b0:949:c60b:7b5a with SMTP id af79cd13be357-9562cca591bmr2805848385a.52.1798316462127;
        Sat, 26 Dec 2026 12:21:02 -0800 (PST)
X-Received: by 2002:a05:620a:199e:b0:949:c60b:7b5a with SMTP id af79cd13be357-9562cca591bmr2805843585a.52.1798316461642;
        Sat, 26 Dec 2026 12:21:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea270e8sm4287792e87.82.2026.12.26.12.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:20:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 22:20:50 +0200
Subject: [PATCH 1/2] arm64: dts: qcom: sdm660: disable the CDSP by default
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-sdm660-cdsp-v1-1-c3d66a1e2ee6@oss.qualcomm.com>
References: <20261226-sdm660-cdsp-v1-0-c3d66a1e2ee6@oss.qualcomm.com>
In-Reply-To: <20261226-sdm660-cdsp-v1-0-c3d66a1e2ee6@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Nickolay Goppen <setotau@mainlining.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1077;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=N9xf7GfArWRhDhcraLfRYGwmypOn/1jwmVh+b9IaZds=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aB4uL9l5vYdj33rF8046FUyKIdO+RFat655h+dkZQ7f
 9eXDVYKnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYiKcKB0NvJWsUp2BaarH9
 Wq3JxyW2h/wqXymyTeJwbJjTAVWG97NbCx/a+GTp/GtteOx1XLYoocJ/h+KhUuZds846Ssfr7D1
 727vab0FMogyzDtvJ9VnfN759y5mazftKo0uImVFK7F/bK0u3exa2L1mYOl9tzrPU4Nh58K3g8U
 vtvHU/+E9FRK3puyVoEaMYs9stpWI+18sfmipv3FsnWuWkWxRevluwVOFY1dukZxrpEZ8693Yfj
 nz7666UnvnKpYun37LwnmQTle3UlKPMot8Xq3Befn/v3B+blk+/F/3n+yk+J0Xhc3fOnzv5bHW9
 Y9Opy+ev3lMMuMxe/ovDortItl1FfOIKRn3/dHZ1hwl7AA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA4MSBTYWx0ZWRfX6yXbwEo6Ph4F
 2poclaMzZlFcMsLPFRC9dRznFepZ1i26j+QkXktJWM4uR66Jhnm694EC5SqH5ZU3DQCJnSDUHKw
 CVJF06Y2eVQjEWBmuLhrt0CSqqBJuq0=
X-Proofpoint-ORIG-GUID: 84qhWdSCttWJnSMSnxZ0D-kdSJeVqK9u
X-Proofpoint-GUID: 84qhWdSCttWJnSMSnxZ0D-kdSJeVqK9u
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b3021ae cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=2kONMH5jI0X28m18EgQA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA4MSBTYWx0ZWRfXxIQvzejr65wh
 FeCzVAm2L+ARLnocyag4MVPXluJ/Pw1IyR785vDT/v9MTY2f7PQe+kp4DvZkR5zJsv4DWFxqEf1
 wWlEIMk8kkhRrE5O4GbAn2WJmOOa8UC3O+Ob7YvP126HfL7b1e1gZwQ7YKKddqKr0ntsXA13uB2
 KDOd2WFCROgQkO0gHEtvH1OIN/cxtGtrQNo61V6Vwv+9AYwaiEHXIaAtEJQkQkwO/vn/KIbymwp
 MI3OKiJMvV0tYBWAAY7X1Xpa/4iIZ7VE84ZqtcPRCLtQrS4lraJj/VLTO71NYn0Gd2vvL4dFCrz
 /oXHurLyuF756r7EE/w+FD1Y88yot5qIZfzlNzmVQ4n5vEo30bJyxHq5zNVKa554guiEsGZqprv
 Ddc3LZd3rjlCWLXEofwy7PsQ+wFcqD3r1YlWFVUNFWfPbrgNBprArx7t9BrvE797wQOnbWKIG9S
 kjCSyBGBC0XQNh/vzlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260081

The CDSP of SDM660 is enabled for every board, without a firmware name.
The kernel then requests cdsp.mdt, while the CDSP needs firmware signed
for the board, so it doesn't start on boards that don't name it, such as
the Inforce IFC6560.

Disable it by default, as is done for the other remote processors, so
that each board enables it with its firmware.

Fixes: c0c32a9e3493 ("arm64: dts: qcom: sdm630/660: Add CDSP-related nodes")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sdm660.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm660.dtsi b/arch/arm64/boot/dts/qcom/sdm660.dtsi
index 0fca9662c64a..46ba375d738f 100644
--- a/arch/arm64/boot/dts/qcom/sdm660.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm660.dtsi
@@ -336,6 +336,8 @@ remoteproc_cdsp: remoteproc@1a300000 {
 		qcom,smem-states = <&cdsp_smp2p_out 0>;
 		qcom,smem-state-names = "stop";
 
+		status = "disabled";
+
 		glink-edge {
 			interrupts = <GIC_SPI 513 IRQ_TYPE_EDGE_RISING>;
 

-- 
2.47.3

