Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129968;
	b=ExI2nXIIqJQlRMacqvv9t29eVQLcM4zJPt1jwO32brWpooA+v+0R2j/cVrjWcaclnjIA
	 NUd3QKcPi9AsYtfme9FtuxcqjKGj/RZ7L64KdAPa/d0GcrP0KF2b3YEpAK8En5JT4D9fT
	 qDV8BYyf7TR9bD3ntygCq3Z7473bTz7+8S+S9elAVkCVXhRbmzikvVoUkcwF//JEyn1qM
	 X4nPO8JJQhoxYHwHwnFSGmH4H9PSxC/bZd4XM/1pjtS7f3FolpckhcEUlQYHVqMLN0FbD
	 Sd3tmuGx64ziy1J0tUrPswNgMPoH0EUojyab4fwpt25o+o2UyveiafZjxRuhQpRjEQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+4OdKtBkMlVocSiOViDkwteYw+81H1U7mhaDvSgfyr8=;
	b=N4hSQK3h3W58lV8QjbqPEFkATXjQ3tUeVvsJJZ8QDuP12QRBcLRJ821qJLKqO3epcdlK
	 unKRpxT7IV84L3K5rzm5QD5V99343URcOslp9mrglj3u0esDSd8MKfKPQ8BW29u2ddJBw
	 8qMy2kd9F8Z/4WGuGNYbORpYtdrkayNoM2iO9Y/QwbBh1t9vuNENvfz8FonDqOaWjAcCp
	 UaG/sqFbGu5k/kND12ZVrK12QBRh+S0ogY8J7+2rK943PLMy1xL/2x4Bh8j4AEZUjJpjZ
	 vNmwJOfS9pOOYgFjjxyQU7SBpkatQyg8QNRfltv/JFXnLF2Cxj32bmUAVxuAuC4cndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDGeOKwa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kh0AjucK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A04606A331
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A04606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XDGeOKwa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kh0AjucK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AsNQt3716622
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:59:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+4OdKtBkMlVocSiOViDkwteYw+81H1U7mhaDvSgfyr8=; b=XDGeOKwaPejoc1F9
	RlWPd6jRsOrRhMTOaAJo7ZoWv8ba9E1Z8mkpkjXgcDvmYCSQgsa4pRys+Tl2GIZA
	xKSxps1dWoZmSRjbjOdoaAOZhyUIzZxTDE78AeH3smDY7T1H/GPsIbbVmo4X0vSm
	6OLWegwBjkjSv8OzDropRiTwzEmz6zbysL2Z7Gg0KlT3VmDJ4+kIxtm1KlbzW/NC
	EuvdLKym10DmpJmuy5ubsWW/9XIvFkSg1/kPgBwj8NIZ07uWouPxneCbiabwgV8/
	BPSM+LaIrZ9FzJqbfEvfdQnE/hQ1znmxa/QIM8W0MYWFIhPMGiTN4eo32Yhk23r6
	Lh2Xig==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw78ff4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:59:26 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-89fb6a45c48so9098355b3a.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129965; x=1796734765; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+4OdKtBkMlVocSiOViDkwteYw+81H1U7mhaDvSgfyr8=;
        b=kh0AjucKOX5DBtPw1y2/f+Xs9taf/RIA2TMftWF19OINKnUv3AlIB/REdkOz0pN2w5
         wEDbXBzUyhcYpjOkkFIWi9rtql5cjm+28/VIOlPg6QDLj39ANqc5H9FkBg15Kz3Dyppf
         9fomAmHtaSKB8yMMiiTeFPwHAFgfoAS+rJ6ejnTCcekWWwHvzrn/I1VAFD9lZycCoIku
         pNZegnj5V2vmf4hdlYbVv8oICpdxtbE3sLRRB6sL3JoBqd5b1JqMfbCKum1c0NB3o0R7
         SpbPv78IHSHw4kEoO/CslkF6oYhNXNUGJ7kKTCtqqmia26NoBdhDL+vI6PX0N83KY5Wc
         3OdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129965; x=1796734765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+4OdKtBkMlVocSiOViDkwteYw+81H1U7mhaDvSgfyr8=;
        b=a0i0SF89T9RaBg0yhY1s6ePIROy9vlvpSiF4jl4g6WsiWaTYl6nrTXNJYPW81Op/Bk
         3VGiNr/b6a3wjxvF2Qo63Akux2gUqBz72rMEctRjfJc0cwF6d5tjV575VhJJQ+iZfZKJ
         zUAKhFwzxxem4o+x/GxZu9t9/8GygBCghMYa/hLg+bWXdnIg3gP+bRgIyxXk+MCgyq0F
         ZmNRxU+EpmQED9FF1m3aJ+xk4gOdtrm1LDOATMVUa5IQqqy7IOtRL2hAXOBZtYxqMYER
         Qrv2pY9rWJ0oo7UR9WqkUQjFNZ5R+VlUVThzuoGXfiIsppX3D/XfZKMzHLI9wClmdU7q
         18KA==
X-Forwarded-Encrypted: i=1; AL+hErHLhtYsKbBTGSt7pKV1nx0G4KAOzCD/L1bWsu6Toi093uxy8+To3sHmCd5FJuVD0pqK4bDZAodpbDTg@vger.kernel.org
X-Gm-Message-State: APuU4Z8UlZqYGTAbuKlOw1XJI02L/Ql/wNdzPxtnXi4mbasev6XDgO6Y
	dMyq4uzfmMhxK4UmgmTOme7lVB9f2XU728x9poLrH3miHXFJz9o3wZFq/G+e34Oqk+r2H6MSMDv
	HizwAKOBuNrWZLgUeyJ2KwV49U+qtPY700c2+RZndFP+px9tT/mSgfAKyPT/cesfR
X-Gm-Gg: AZFdTZcZjgEm/HZz6VpVhZqM6iUXTX9iPutKjC2CY3RYeSdoSES9qfrNXr7GtQltkIR
	QGIsiDM7ePR+9fA8QL9DYuZ9nqCyfKt4lrKWEwOqLMGHg+irGnJqqkUbKzdbsVnjJcYg3pUOBy9
	8qt1mjRxbThsUIiqkYDb2TapDut1+GJWT4sq2J1q9pDz3YSpq1990Tdrq4xGFsMfQju1Cuw3VTR
	TtFMJupKQFffePZVtHhvfbOFZN8KoOkeGsbIk4gos/9ymgKnZFi0bgpb2kqv+JuUmMqdGe2deux
	ECG603amQGyCSbSSY97vIaPFoLjZ5r/ebQzVhXZXO33U2xLHZzfoJIck6665Q4RKGCT7INZ5Nxf
	V1QwopeGBShrRlQ+9MRYmPVzi9syfyhBweqXVEecuM70F4gPXZOJzNC7EASf0YWbdBKanT5sNsN
	0+8mBX
X-Received: by 2002:a05:6a00:4189:b0:899:55e9:880b with SMTP id d2e1a72fcca58-8c87bacb423mr36298280b3a.14.1796129965359;
        Tue, 01 Dec 2026 04:59:25 -0800 (PST)
X-Received: by 2002:a05:6a00:4189:b0:899:55e9:880b with SMTP id d2e1a72fcca58-8c87bacb423mr36298255b3a.14.1796129964881;
        Tue, 01 Dec 2026 04:59:24 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87420be40sm19539289b3a.57.2026.12.01.04.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:59:24 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 18:28:57 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: nord-rrd: Enable iris video codec
 node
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
Message-Id: <20261201-nord-iris-dts-v3-3-70f2111338b8@oss.qualcomm.com>
References: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
In-Reply-To: <20261201-nord-iris-dts-v3-0-70f2111338b8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796129947; l=960;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=pHs2EXt3Ly7kxB/mmRHMk/SqMUVWrt28kbSeWVTkUgI=;
 b=EFtdcr5GY7E0o1RPm35sMrk4FHnEN2v117hNtnQhINXTCe7crdJb/mfPyZ9WYHzLTrimYf3Mv
 LDCiG6HcsK9BBzoca6dPyUkSFA93xR3z0bUZGKiKQYvrlx95NxO0Oxm
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX5ZTmx5qzWPCg
 WQ2z1AcBkATDJvaW6tHgAKzm+iqwmf3ExUe5+0rSrVtNenseJwD+hYolrCweOmK2HU49w0f6ger
 cu6b5xS3ehtl4VLxokoeb8xfEBrl1t1ts5EkoyGGK4PdsD9EjzLH/6+4ZZi+f4ZBU6nv3WAFVwT
 eKhHwnQ92I2coKSlj3klitZQJ4lB87yi0aQa2lvy7SqlevQMYHDwjhTw9LjCqOfDDITF5KpymiM
 FDpsm027UnBMvtN6QmyD/9xNg4vvZ/1g9LrKO54wA524sTbZk45l8hWLLQr5LLqIg/Zc+XsD6fd
 sVyckK8mRjDzalexBxayqWCQ5/fzAxgMNyy2VwRCZqlTlFuxvqj+XJbbIBKWb/6aHUisJGbEArx
 pYLwt/ML4UTY46/83t6LMBYhJV8GkHmyeK1hbSCCyzMMAuZrNqgV+lwfeHnAI0H4uW1zN6syrMP
 ejV4WkeAYPRZf6W9VtA==
X-Proofpoint-ORIG-GUID: qwJdgvxQ2-_-B4TpH9i-Y6QGCMnka7PQ
X-Proofpoint-GUID: qwJdgvxQ2-_-B4TpH9i-Y6QGCMnka7PQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX9GpKFwHilM9F
 EqqstQYvsFyabmL60lFcYGXAnt26K8XgMCKVfAuDAB4l0wgwOIM53n+9LnMR0I5H9cuQsFuFIzm
 NB2blUrf0cYNjxVTMwqnfrBPmtib+CU=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ec4ae cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=HtMBSpEu5xi8YlTHYloA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010051

From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

The iris hardware block is described in the nord SoC DTSI, and enabling
it here allows the media iris driver to probe and use the video codec
functionality.

Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Co-developed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 827d3ba3a2383..cd57aa8b29c27 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -475,6 +475,12 @@ rtc@32 {
 	};
 };
 
+&iris {
+	firmware-name = "qcom/vpu/vpu36_p4_s7.mbn";
+
+	status = "okay";
+};
+
 &pcie_phy {
 	vdda-phy-a-supply = <&vreg_l6a_1p2>;
 	vdda-phy-b-supply = <&vreg_l4a_1p2>;

-- 
2.34.1

