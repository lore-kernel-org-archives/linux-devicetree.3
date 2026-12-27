Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402615;
	b=nnLHsP8jSBdazoAq4HxqD8BDimQ0ATmyxr9ewYZaaY7/pgElL0nIzNe0ZpO3aSYuGa6j
	 Bve94PG5DmKULt6LQsMrxJ0qqi4FLsyx+pcYei4XPAQ0jyhq+BLOccxauBrDWRrKpVUbd
	 GkLu3D9FEIu51H1nqU6vukhNjt19HxiIf6fMCKsNWLo2fDIVnTJQXzrpdXYvigFj6hY4X
	 sIpMP8LiTv5VoLZ65Eji/YtJgsMiI9arY3e9Ew2JNtG4P7BqIedQnWHdVCTpco1M+L6sz
	 riZbhV1sBJ3fA5zsYH8GaCgJv5W/s5e8Z7CW+6NTMmx38gI9U9X6FBc58pi5lMUwDxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zH5tKjEWy43ldhc3VPdyDmVZVIB4TEH8DScxsQsrF3E=;
	b=K6CchPsv0DttlToDpPu9e7ve5arJO/fkvABPykyM5USODPOq347DHUDBc3TPJvCvAWL4
	 VS7oVOmjatIUSvFoggum/uTBkZ07fmaM44G7DSadtVPs/5vlz3U5+niVVg7v7s9KS09EG
	 cW4oKi/jaJ9tieqsMMqtW/hBSp6nLQ9789Wapjtp5IgFGonlZLQnFxbXXOXOVIg19LWO9
	 PRNJuR/8d74dUwND+bDB819OAPU4+PjGElCA4GBwZ3cg9RDlAWY6duVgYi+f2L2wfXchZ
	 vFE2V/p3ysxxJ4S0DIe2VuQ1AoMhiT/M4d8ITG9Nj+052bDsPtu5+F2uyYmVGf7XPnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BY+3BM17;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avwqLecM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E074606A31F
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 20:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E074606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BY+3BM17;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avwqLecM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BRK1nxM022992
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 20:16:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zH5tKjEWy43ldhc3VPdyDmVZVIB4TEH8DScxsQsrF3E=; b=BY+3BM17u9C7IzLL
	KxSQ0rOwo8zTd8+313CgzrhV/xTZTLrWDbNXvjFVtWOLTwmSYl2FI5SykDSuKWiI
	0hk3Z9SzYY/Fxibrilz31bGRyg9lVC6C5K05QK7RuBhu+Atmrii2HVkTZc3+Y2Es
	WcCvGIHJDPmvPVhLBAE6jI2UblHvHx94OATbZJLBInyxW0eF8hykEWmvXeYUoyqX
	yHgqaj6SN/0+4fO1JlowsiEsEcvxEY59hzH3lHolvShN7F9sshC45Z0vJpEbbLHr
	d1D+WUyiXo7glIHv5Kc0Nhrf4x3o+6p0/7D8mc8V5TJLrWYO85eLMsm+J4oPUyVJ
	ESlQaA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9tyh2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 20:16:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95370f75f10so947759285a.3
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 12:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798402613; x=1799007413; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zH5tKjEWy43ldhc3VPdyDmVZVIB4TEH8DScxsQsrF3E=;
        b=avwqLecMLQzjZifI1auMfDSmFwkEmNc6MCf9pmId8frVsgr3XQE53dBYf6fHXm7feL
         fqiLC0s0bJICPnV588zwDh4cqRKFd68JzgRrHKj9l7ZVOJF92ZfaeR1bINKbkIQhYt7C
         hMijZsipaoUcIbBs3Z86AEy/IfPfYQlOC8YEt4qFD19LK2plkZZvEs+2kXN6EoxZMx01
         cbF7wgWfrINiiW6vpTxl/4I7ZDXZayGsU2qaxUiIRVu8PsgZeIWEej8ym9FCXl1vuAJg
         3Sm4CLMJTCYaqflbuBFUVpcjl02T3p6WTe39nqBQRbdBTGKm7PpuD07o58dwhCkZGKT0
         J0Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402613; x=1799007413;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zH5tKjEWy43ldhc3VPdyDmVZVIB4TEH8DScxsQsrF3E=;
        b=rhvAxbjkKnj+3YD46WOpLl+dymF1R/vn2arQDGJbwg9pmj7cIki4XyeM9dkS1Fgz2Y
         4dGYHDA+bw1IVllOSMsUShjtBaJOIxyv+fC+jbhmucd8ZsyqvUF12eZNey0KeZnO/yuq
         AVqy76e6epPtduPSQWeNsD26x0jaqHfbt41SK2M9m0tULutSGzXYoXGxqzbkRvMQHcX4
         SJsrdsj4yzm0176HXIrqbFTnMmzXf04lY/sbzjZWY6Fm6FqGrBSEcmYz3xhVCq732ekS
         GHmXSerK0Pil4QdEPnohqmaI3O12XPBecrrde2DN1yVnylUoBY2D7Tj12qo4rRwxNwAV
         Tt1A==
X-Forwarded-Encrypted: i=1; AL+hErHvlhTA9+0tQccPp2pUJKB4XmvrUwTU9bkD5kuQ0h+nH1tSLNtV2oDTLMt13TkW1XsbGL1jW2ZrkuIe@vger.kernel.org
X-Gm-Message-State: AB4q+uEI3JvfXgfAG1AxXlEpGsFVoF9qRUbdkZtNJ739B96rMTVnWusG
	6yOXjr/T/MdZc9FFs2PzHZN/O7Yo6TREItZLeZn37TZ+bgwsnhZ1hhYk5v/9SXMnq9efJYsFNxh
	Cr8h3F0IlwKiaclExyrGz0kujV+X3H9+CXAPCJJVNf6FMa0Qi7U8rBFxxeWh4EHgZKFZ1Bb+5jX
	M=
X-Gm-Gg: AZFdTZeUEC6TomvP9bXA7odSHLFz/4+x5F8YdMyH5roWttxrImuNSCPqbzInBGhTrV4
	hm3HZq2Une6VaQSTjBtUiaPzGYJCwMucrkthEGQjUdamlZ34z/LCZGmpuBsoWIASruUqZPNyGdt
	+X4j3qt4RbDr8EqPxCeQl3Pl6heik6dp4aS7S5l7nu1PL3D+uB0qnq3JLKzFrLN6l7h1rNTd0Gk
	Ls1m4xTpUaqXYul0r54axyDfvsx3TyLrNIYVWTGNBanXoeT4ijY34d+SLx5YHoUiMjLCcDNURpY
	CsFx2Lh/GTE6Sn9DvBX2BthaPBT4O2Q8Sxr+1QklWW8IZbTZzz4/auZBvaOnR6aeyUKO34WZk31
	rSZl9Jrl+UgtGeWJoVBhJEPPN3oYuIRr+0j09+www21ANox7BlTrTzr6wrNvSKHN5fY6ynZXjYc
	QwFmC8YSpO9KTUbIKlJMcWrLLzcwkRET/Xtq5m9blfg9D6dwS2C0pJkRL+Y+/OCRVhKe+HD2uz
X-Received: by 2002:a05:620a:2a0c:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-9562c2ecd09mr3546654485a.23.1798402613405;
        Sun, 27 Dec 2026 12:16:53 -0800 (PST)
X-Received: by 2002:a05:620a:2a0c:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-9562c2ecd09mr3546649685a.23.1798402612899;
        Sun, 27 Dec 2026 12:16:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d413680fsm1989992e87.52.2026.12.27.12.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 12:16:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 22:16:35 +0200
Subject: [PATCH 2/2] arm64: dts: qcom: sm8450-hdk: specify WiFi calibration
 variant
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
Message-Id: <20261227-sm8450-hdk-l7e-v1-2-1fd1383ecbf8@oss.qualcomm.com>
References: <20261227-sm8450-hdk-l7e-v1-0-1fd1383ecbf8@oss.qualcomm.com>
In-Reply-To: <20261227-sm8450-hdk-l7e-v1-0-1fd1383ecbf8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jeff Johnson <jjohnson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ath11k@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=946;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ublt8a1EGX1WtCX4dd+HJeZO71IEw6MM5jB+sBGImUY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMXIpxeJNigA38CinXDvVyWAWEITnyVpjTnr7X
 tTicPRz3duJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazFyKQAKCRCLPIo+Aiko
 1ZZZB/44necsYpwjhk08zqNJkbkvNgWFA2csbetcMtLQQDi9UFdq5tFsX9vhdDknm8rWzaHrz6n
 9cqA240z5+J3DHiIgT1S5yZ0k4mcwh2g1R+5a7tulxuBS6K8nq5bt1JFekIaCOZfV2xoFwXgcYE
 pUpnhcJB21febTPYWBBZZlYk28EFlbdBNIILSRkwHAxYdR5qSkuQEdx9KfijNuhlIj4iGyI0Ana
 KfD5QlVzaDBUk8OL6HpMjLH0GB6A5pTgKxw3e8J/hlKJkBkcUyXP0P0QsU1GKWk9FbcoU1In2T5
 KklIfYi+mPXs85n/o6SnbTlQReMHu6Xtzi/CmgHz4YZ38Rfj
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b317236 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Ci_DdOp3JmI2WddLBCYA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: v0w3kY51CFzkmxU_b53xTw4Bo4vfDd3Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX+vt5gxECSjxy
 3WJ1RsthR3HaiksWPpgmkROSXIn3d/HD9ZlQ7ywF3P6xmhLLftm99CY8zz1vFyqzyUvnuxT0Jgp
 fxaZt8XHq2USVe0naf+fW3C7FmsP09s/2I832XxOh1xnwnaIUdmSd8sNYinttmg3MKlDQKnMetg
 d1R/ZCJ15hR3xBz27WQL9bZ74eEhfD6jkGj0XYbupTLSTJCn5J/gPvqgA3O4BVPfkqyJlkc1/+q
 sIXVWxg7UriItI2Q7brJ8X2PtRf94lBDtnpNRHpJutvhSfNkQDTuWeAE1LlGW4asuAdwDqubfHX
 7dyGTx1NJAy8Hwrl6yKGFGCJgvItSLxXUCZT8JJSB5WH+dEAvy/wwIryGiH8I4bOwk/IPbLROav
 6brOGEvLzBCabZEA3ZfUfb7WujjPtIH9CLurQ3SA2plPZRyJmmVkjm4ACvLOgHvRsBEQzz5hw1f
 OYwl5zL43X0rgD5TU4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDA4MCBTYWx0ZWRfX7xssAGAFCbvy
 zFBnH6zYTSW1ELrnplG/xH8kna3gXkTQ2mc6B3eRBvIOgY/4RcMrh3GiPkkHpG2tmlNzvZKLU7I
 eXzKmQ178icoKaNKQZ1o1OVlMj/L6GQ=
X-Proofpoint-GUID: v0w3kY51CFzkmxU_b53xTw4Bo4vfDd3Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270080

Although WCN6855 on SM8450 HDK is programmed with a non-default board ID
(0xa7), nothing prevents other boards from reusing the same ID,
resulting in a possible clash.

Follow the lead of other boards and specify the calibration variant to
let the driver pick up the board data for this particular device.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8450-hdk.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8450-hdk.dts b/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
index 16050140a320..e4cf6cdcd369 100644
--- a/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8450-hdk.dts
@@ -777,6 +777,8 @@ wifi@0 {
 		vddrfa0p8-supply = <&vreg_pmu_rfa_0p8>;
 		vddrfa1p2-supply = <&vreg_pmu_rfa_1p2>;
 		vddrfa1p8-supply = <&vreg_pmu_rfa_1p7>;
+
+		qcom,calibration-variant = "QC_SM8450_HDK";
 	};
 };
 

-- 
2.47.3

