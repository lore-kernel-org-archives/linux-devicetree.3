Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591107;
	b=MdK/OLGtTIpc8JikjmwscNiHU19FYHi1Iw70Ic3QF7XS7tPK8oTX1a/Rgwif3NZ5uGZd
	 gntKzKezcqe6cOuRoQg0ajFVy4pfXQGQMJeYOGWAd0J9f7LhtMLvS1E7v6KAuvdcqWSUh
	 D+ckL3V1roqht72xO9nKLwFgkBazpksToMKJZOmKKn008LAB5dTiNjexkKCuGKiyOOVny
	 1z4BISVUXoGnl620+SjMRvdlD94ZG5WZ5Js+HDGgKkDOaRgoLLZN8ryvUi5K8n4sW1zLO
	 EMPKdXnt5cqvqelT5klmezZng3kdyRGEb6MWOjy8QVkyGpxtQns+ur2byrKsNaaqqEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591107;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6RmKiS+KkJ3cuaoqU8lbrMGNiQVhPVtXaK2Y3q90nIw=;
	b=5VpAIMR7iujxUMWjlYcRgp+nnWaIkyD3Wfp4nb/DkRYGDsGATINVJmRgVjxWpQf4DlaJ
	 kHaqaVm6HBqcdYD+QgHiSSWhWPYnWLNhRifrm8amilPKUsZ/emEnHWpNtvfOhzmg+HbPq
	 BtJ2Ijn2xid8zqziKimzQzhRy5vqXSTwwPgMLvUy56Sw2EY7vWSuZlE3thlt/Pys09uC6
	 AIAD9N06LKQnO9/oEykfhahNVvsHQRBRdgHbyN2fuGMUYRDsRmMXcrPN/FjXTou+Q0d9r
	 Y2TxXJSmAAGug89Ol3jjOn9KC5//XeBE6t9oiwzhViKHa92fqX3VcOKr45u5eAMtreQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaoKvsfb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRr6ttly;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F37A606A333
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F37A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaoKvsfb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dRr6ttly
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q70q3189171
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6RmKiS+KkJ3cuaoqU8lbrMGNiQVhPVtXaK2Y3q90nIw=; b=SaoKvsfbcKVq3SWL
	JyMrx6yJw2WhRMLRd9vbihInQfXaSoDDzWPUbOPNRjgmBbSp0XoF3cgAAqXyVWJw
	6MW/Pp9iKPTYMObjYJd1pgsIEV661o7QN9uislna6B8tvJDzDrq1Ej1e0tqw4k7Q
	9jurIUa3FswBPKBYywIfVU1eRc5CpqRusHBkp4GXCSiwNkkMEhdss58KMco+Iwvg
	hK2WaMMn+M+9BrcsxbH5iWqoowWcss7F5K1BrkiCNB/eo1PoHh970849pDUeY/jc
	jBPs2Rb1VCKCaXWjRT8b+L18at3Tma2PFP7FPVp8VRZfqmjRO/JZ2/MJ+k+BPSdR
	wYS6gw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313uj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:46 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f23cefc9deso28495b3a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591105; x=1798195905; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6RmKiS+KkJ3cuaoqU8lbrMGNiQVhPVtXaK2Y3q90nIw=;
        b=dRr6ttlycn1k4NMmdMApYl4nRJvCr+XvlUc2kFW+CbFcMXckU5FreUwJTbY7aHqKmq
         X9sXERkUUcAN2FqtoB/kaE0sUngOFW0VdZqS7mhuUl1CT2ogIFLKnPn0D1GrsLB51gZn
         oTOnEa32eDrVsOAdRq55l1ICZqYWZlN0gAQm0EZNPhxcoeQ9e6VtMluvd1+YJksHKtpA
         apohm9qL115pL/hCM7n4Xjt3KXIavJ8V/v7anqcxKnsf5w9SCjJjd7uBRTmaWWJpmUe4
         /gS2VHPHj3ZUiPzp3qu6zcGKFHShuGKsRUDp/958AAtiOh/z1DIxKNiE3EAtUKBMxVkY
         C4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591105; x=1798195905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6RmKiS+KkJ3cuaoqU8lbrMGNiQVhPVtXaK2Y3q90nIw=;
        b=OvqkvctPEhIrsj4E0f8TX5C+nrQx1pzR75v+ewO7KNOwx1IrP8NAz6oPyBDQ9/gUGk
         +ol+Y95kjk7R7PNdzbOPtB2swkNnWjZCToz0jBh/Us6qoFBPU1IZJhJ30BU+I1OGv0G6
         7ZidWOpPjgUnSxWRw2PwQ8o4a6Yy1Tg67ldGJ+Alw3RzuXos0IYZaQbf1T6wfarVgpt1
         WK31b1nYOtwtQIhJdrOh/sA6UseyK/BBvDOBvAhsxPG1BBhJi1ttzHDSuYUjFSQZuGDa
         aSG7Onvy3AUYeKMATVO8siyZy6IC9lZfrrZkaxDxABoRIaWRdbVBUg4bPYxAOoe9omNc
         zFmQ==
X-Forwarded-Encrypted: i=1; AL+hErFKFH/aC5l2jdFawjT8BgpVVU0ILp9JOjiYatYwQ/IKnj5NDQEW1NGV7EOvOsW1yMYsshnOVOaOtKTJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHvLlQylLvtyhWPpZRzbMUUxRNrNiHpqooTT8NqwVtrNxyq28CN
	qPVXxQbDHQ3A0XnWj5a+OEisXcsUITKveIvCEtWCR7dLjJV2LffoIkY0lzUkS7rjNYaXx8TXbx/
	4H8tszg/BXB3mgJ6Vr/mWi1ZeCeF8C+aGuI0qELVsuH5nNXqpGLPogPdPpgTtoH3f
X-Gm-Gg: AZFdTZdV/QpbgByp19eC1BGOk0dNosNahWWgknWXTpO6HIgvxsQxmM0jY+0eqfedZzc
	VcCdlrJ9WAtc3UPEL/zvXuJvn15QpLEhcIEVtho+2SZEofFUyUi7KoN3fkbU7EszbYCeg7OF4JS
	dQljrCGxeBVy5D1nL/DKmMHLFpPHLVQ2eciHL04hqHq5240lpqmMwRy/ftPGXiloN0yqYp1Y/Iy
	R3CA2sMl3Y6Irzp1ifBSGfrxarcWAQt+vrS4WGiFGYR/1YXxyvgdgtcO1v3zx473u9Ki5RMI+70
	zU84AtkFCBUTZemkvHNgk81fl5pxhII9cIyie61Z1IjHyHEIeeP2kY6iu5vTgttltLPGe0FcctL
	kxp59rRU8F7LAyhiJN135CIrAIZCct+oPhD+8rPUfMZmXG1yyrg7qwBrr7LA2x3GTs8lzgpSNEY
	XiHo/hZBuOXAHbpaA=
X-Received: by 2002:a05:6a00:1bc6:b0:8a0:6417:8f9b with SMTP id d2e1a72fcca58-8f188dcc1e8mr3705089b3a.32.1797591105324;
        Fri, 18 Dec 2026 02:51:45 -0800 (PST)
X-Received: by 2002:a05:6a00:1bc6:b0:8a0:6417:8f9b with SMTP id d2e1a72fcca58-8f188dcc1e8mr3705067b3a.32.1797591104800;
        Fri, 18 Dec 2026 02:51:44 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:44 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:14 +0530
Subject: [PATCH 2/8] clk: qcom: camcc-sm8550: Add MMNoC voting for camera
 titan top GDSC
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-2-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX8xhEBQcLOQfP
 kgDx8dHrlqU6oZWhQeXvZNG93SFc7L00l/QOHGfkA7XzgkRHX3fYpoBrSLI18RzSwELKc2RkHVv
 Ha+YLcwYNNlv9ztEtxXB84zWW7e8kqM=
X-Proofpoint-GUID: ywwpBhfjXELb0BmNA80h8Dl7CBqGdYgg
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b251042 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX1E9KmFxuW6eI
 ZIyRVz7bPE/7lAnOuLIlFDpJlJi6XH9uWKxhCOiv/QVWZTy/+es/514JoJrI8+ZmwBnQ00W5o+f
 f3gDkoHd5yo0ndRdHAUhuiH3tdSP73GoLDMoxKUH1Y7REC4U2NJZmAO5i8xlo3DiDdCAwAjDMPt
 4i+VeXFmNjjKikmQ5ulVvnHYVHhZX2VcjEgamtqxRIzMhXZcK9NblSAWE7q7D+ynQQgWOyS1zOO
 0ndAatkM9FhlOoaa2tGQpKlniIv6xwDKwE5M3/wwTf47PiqsLDXldN9TcY6Wz4RgVpfdUypl8jQ
 v1vKU20i5PMoyj9iEYNG6xr/UsN7uDvku6nR8FZyHzESo1z+bIEpi7jyImpKIXv7CGOoFwfRAt6
 tgQDIFSq3ojp5chPEpz36kIdeu56Y9MLlp2dwnrbkDlOlk26MOZg90TZRGzC9rRO2ovLwl8ChLi
 XWR0t3GkgX5pmR6Q2Pg==
X-Proofpoint-ORIG-GUID: ywwpBhfjXELb0BmNA80h8Dl7CBqGdYgg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to fail.
Fix this by explicitly voting for MMNoC bandwidth while the camera titan
top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/camcc-sm8550.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/qcom/camcc-sm8550.c b/drivers/clk/qcom/camcc-sm8550.c
index aaae5e6719052c6c7de33d373bb152de84fd0967..d47119df2f39123ae6a2ba86c37db3231c6d1e01 100644
--- a/drivers/clk/qcom/camcc-sm8550.c
+++ b/drivers/clk/qcom/camcc-sm8550.c
@@ -25,6 +25,10 @@ enum {
 	DT_SLEEP_CLK,
 };
 
+enum {
+	DT_ICC_TOP_GDSC,
+};
+
 enum {
 	P_BI_TCXO,
 	P_BI_TCXO_AO,
@@ -3319,6 +3323,8 @@ static struct gdsc cam_cc_titan_top_gdsc = {
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
+	.needs_icc = true,
+	.icc_path_index = DT_ICC_TOP_GDSC,
 };
 
 static struct clk_regmap *cam_cc_sm8550_clocks[] = {

-- 
2.56.1

