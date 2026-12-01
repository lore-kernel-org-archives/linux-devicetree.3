Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140080;
	b=cFVr7z/FKFOjpWwhBdpO3HXBhhDvOg5CVcFDLbrA33z3kczkSx5O9uN1ryd24Rg4bm5B
	 mbEzXJzemFoNE4+rv/zSGhg933CBoBs7EI4aYKSFCQRuifwkrAdZEaACN4Z3HzFidvZrN
	 yyyLsDwhf4dRNIlvZ1BOONPgQQUuNy765XT8BW6D6dPk3mK26Rh+1t0aat1Cv2RhPC/Jg
	 35/bFl8uifhLAXC6zuC9EoWpfs4M/ueNmo3wwHRZVUrspdB8C+/bttDLlCTbVwMp4KlaU
	 qnDU+TET353vYTOyj75fiecKwxChikFWnQuUTdd6tuQWCpaNbUDVk4tUYDdfFaTWGVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=27u72wzXye0J6kg0s/fWf8s5hLbMsAY83+FoGjN+ues=;
	b=5gHfE9Xtn7mLRT4SY086X4HLivb7+bASSwnEuFqlxEorw00ny0j99HhWxF90sBYmJMwY
	 Q8+9CWeew+g1gaZ0YEoxQ+ZJtpHo0pPa6u358NAkhLWNqhPsDEqVvCZLiXKOH4jDmPqBV
	 lUjwbMzJEHrb9u9feC/dbHIVkfbwg3b4O1fmC++oFbP5MhMRLy79N9jJci0zds1oA5/yN
	 rPpShyvTrY00Yb956WJemV+ZIKMq9RMqNZRjrsvbtXgAYvky5Xfcx1OC4f+XBZUlV8oOZ
	 hrPgBe62X9nMTnARHaOb3wXgYxZPHNVmA6r74IqeFoGpmWElBPWLATdiqBdDAOhMtsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6Gyve8b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iyp07DbE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B34606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 15:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B34606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6Gyve8b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iyp07DbE
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7ExC2749872
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 15:47:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=27u72wzXye0J6kg0s/fWf8
	s5hLbMsAY83+FoGjN+ues=; b=K6Gyve8b8DIk3H/SVSAAzj6ajxKs9/92TNvX78
	rszyL/PJcte5QotSZyplZuCbok9soIaD8N2FwkgX4MiTXcP9wzoFHPR64SoyjtBT
	7108faOWhvnnKVheV4fMYTufgn0XQzWS0Y/H32NvPet4SnTx7r/nZSFP/OgJoMAM
	qbjZvDAHVS8iVUZNtAhvk7f07z6UPFrWyqp87Q/iTUQTBZzeLYz3WUfoSk2jJ8rA
	BWmiUXkgj4GcyAPEm63G3qQkHctn/Ie0qgvRwALufLhXZJYT209mhk8H1B+cYnRR
	EJztOQG1hT3kFk27yOuxntde15NC4bYU28uXi4/xKOAxSsbw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33gwj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 15:47:58 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94960131b4eso1174344585a.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140077; x=1796744877; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=27u72wzXye0J6kg0s/fWf8s5hLbMsAY83+FoGjN+ues=;
        b=iyp07DbELxRZquNQzFQr+7bryT5nHjrh9+zQgHU7fm4756gcV7dvMMqKMs+8HyQ1rK
         EL9NRlPVQ7tpWil9dHI3pz5wMwzgrYImW4pQZqRAOO05PI8UB/vpVPgDg5aeWA76RrSY
         5AE0cf2kkGtQ8Qn+a5jd699WIaUPdmkvQsIb1MdhU3AExGB5C6cpr6ZAK8sGxGisVhec
         BIUwW7zh5BGyu2+ZWHsZ2ophQA1gPh7MSsDzHq/sCj1aUpHAJHUY4kD1rSszydnOACMi
         NEPm9eRAYxpZVcy0jqh5+LKRBjnsjuk2aybKIrO3bmTXmZry6uu4JhtV9Jiyrt0pucQL
         hDZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140077; x=1796744877;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=27u72wzXye0J6kg0s/fWf8s5hLbMsAY83+FoGjN+ues=;
        b=Lmco8R6OUmFsRe4vzS+MUm07VV4tTsP9M8Jf/Pq9pVYJWyA3oebeE/U3tkfXpZhijr
         LxZE9aL6QjRvJbUI9RC9UZQSTFzkgo3Umxz9zPwoGwqTs0/GwEzc+NAuM7AUK/Z8T8Pb
         v6/flphk9K3/XLvfc2HffLrWn1XsMjPuOruewTucvOSMDEGKBeheZmiHo24/2Qni7d5c
         LyrjLDOCLtbstqHev0Q6Ol105zZBzXOIgUW7wISJ48mMO2GNbPQo9w9ggwq0cimYjOQG
         zzP9SzbzDUULCCSXE/U2bPQolZhIuXEAjOD5G5jebuF8peqFl8HyMTHugS1+4CgXDcmu
         gSnA==
X-Forwarded-Encrypted: i=1; AL+hErFoAgGb8EBxNczWsHdGyvVjeSk3x5tcM0Ev65TD0Xds7n91JSa7FzUwuWqBszEyu6Xys45VIvvfRsh8@vger.kernel.org
X-Gm-Message-State: APuU4Z9zUKv44hO+JN1mlONac0BzpwQex5LQrSApF+er0bG4fpBjYBUI
	YeEXeWEOJ5HA26j/W7Qd8CaE7ERc8DHus/A3rRwkyZeUr3uWVC7T3SSQEdHM3z6yRi0cOm7egeS
	bW90ZpdqDDXjxWXUF+OzmyPEB1B+6fMVN8Lt2m8E+4VGOZxjWWmkFZUfapOAAIQ5y
X-Gm-Gg: AZFdTZcu7C0nBlI16GximdHU0Yshksfpp4J4GvEcZb+BOY+261cQjv0jvXii2JMOrnr
	wkXKWh+gHjB8sMuB95FDqArmT20VyVrMnmDLnSZQVUXdDUBEaAsTeaaoOsOcBSmVrOHFPyt6r9n
	zj4neE2OK///RElBVx/vkqTZ17I3NcjvsAj2uEuWXNqXuo5PwKSPb7jgdczZq1GT3Clb7eS01jy
	K2LBPK0gQLuBibhaL6kzIrjExQZs8mKyOOXeQIO5/spmM8ekaqVDZzfZPXIAVsh1ly+Tbqc5D5S
	zqeJ4j4CE/JHoMlUAMauYEU+XXuxCV8fIKr6H+CbscoALDC5pSSctbKm288Saw3xefLK7ua/xJO
	aKLdt9WAxBEnNikk+qmfRxSVlX4uliAsKmGFtIUTFwlOIwqzsGzAF2i2EzesSKIjZ73Xuvu8ZWR
	M9aDjjinBbF1/wP8frb0ZmtxVmK9Zw8gk77jx3z1//zpIFB5v70ZHbNHhydtvOYVo=
X-Received: by 2002:a05:620a:a99b:20b0:94a:e52:b566 with SMTP id af79cd13be357-94a0e52b840mr2839506685a.28.1796140077110;
        Tue, 01 Dec 2026 07:47:57 -0800 (PST)
X-Received: by 2002:a05:620a:a99b:20b0:94a:e52:b566 with SMTP id af79cd13be357-94a0e52b840mr2839500885a.28.1796140076648;
        Tue, 01 Dec 2026 07:47:56 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:47:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/7] dt-bindings: pinctrl: qcom: fix issues in pins
 patterns
Date: Tue, 01 Dec 2026 16:47:50 +0100
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACbsDmsC/x3MQQqEMAxA0atI1hOwnSKOV5FZaI0aGGtNigyId
 7e6fHz4BygJk0JTHCC0s/IaMsyrAD93YSLkIRtsaStjS4ORg0/yw82vyw3F2KVEEnDkPyna/v2
 pXO+GsXaQL1HoCXnSfs/zAgxZIFhxAAAA
X-Change-ID: 20261201-pinctrl-qcom-pins-pattern-fixes-2b3964b4df84
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1555;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=zrzbC1jhNibC0Ui1eLlKvGB2AwoWl0B9URGBJ5osIb8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwpho1MwAD+n240W27D3NzVFpUw9EYWsBgRZ
 zF8uQg1urSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKQAKCRAFnS7L/zaE
 w+oJD/0Tc3JSabs48MYpcZqullqtsXPEmD0RdwNMjEenYMZvhYisHl8iljvrApyRCn0sGoh2e6a
 1NYcB0KidoemztDr/dS2y2Fc9zrzbLLFpIYrniEHRM40ECUlSJ2whG17ns4p72Ys3ONM9jZ9Ypd
 JyZypZ0ApDvcrY3QiaoaKqAb0DiEm07vCSjVPsavfMcfn6KVYR7OoE2zIDC9DsQl1LZW5p+js0F
 2ry3fXWRSooHGwPgHePIlf8ffAoaibPCPZ0abM6WksXmZXEo4P29xlINdVyzV41yJA5+7c10Hc4
 +4Xy+n04UQ5UUB/oHpg1vWkWmRfymPQYfsj6+Ngc8q9dU6ksShiDj844SQtBMCduYbHYbWVzlqo
 7MgrC4KpQ2SBAKmB4xu9rzPcDPThjMGjpUaKOBLJhDaP42+vHEVp0RlxAU6JNs3AKnQOtJXsGw/
 6jRkyuOxghxorrfdAEBCmQCQIrHi1LG50gHU80eCwkPSE6vchal1245gstsNtGbHzXI5Mg5lkwt
 0vrEAoW/EoADXUKb2eiByhxDcgmJot7++WqJ2EoPh6tnjhJKTwjfsY5qME7zQHD7jyCnx/uQtZc
 dCFIcOVwbVPspM3SPWSQgm8Bgog55BSWWr3GpYWYEO1sI/5GOPrFgsJoDMz9fj7PIKFHMpSILfX
 Kvw1VfwvJZ39ydg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: EusoKr4lxsGWo5flkw2Rte8vsCp0ZN1c
X-Proofpoint-GUID: EusoKr4lxsGWo5flkw2Rte8vsCp0ZN1c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX3Bb3J6KmpGya
 AJCslTmArrf8vOINabnIpP3iaRGZDy+zcqiasFR/zTABSF/BdiVB5/PWF1hoosCYNp62jPsC/6e
 RVUl95Vgc+5KCrgsElgjb+17Vom6McgNMhpbTT4GheyzlOH+x3tJjzy/AWuW9yPnJ9m2iYotJ4h
 Meuyc/9OhYDcN/H/DgUzU8msEqkprX8J/BvMqf0tBJoARqWG36iwyiALYVmcjA6Ti1/CyAsWL69
 nFUzpB6dWzr1/az9JHtxSj+8KhvhEXWKLVXg8M3KhcoZW5sAg4sQoFDyeparAg6F6+VqkyNvefZ
 ni9/T8YEa2OkKbD9HrH5QJBsuEO/xbV/kkWV/fE0vr3p0Uz0EcXc9GfaVGVVVVarKeWNET4yMsj
 70Ag6JU7EEDrXGh0c11WqeZjn2zkZmD/sc8qXSO881ZuO+OrwMeB9KqUVuqkna5w3LnLoFhhtOj
 3VeM4KVvEeFVSrj28YQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXwE0Y8mKW87d2
 zkNgb+vuXjQ8+EbPHoEdFSdF14oHnxmUYLUUi6m7FXuAhyb9hM2CNTEovnehoBxLpS47G3v6ZmH
 +uqw3UqO76IH0b7A5ymjhR6L0wHV3s8=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0eec2e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VmZFZMPQselt3JyViF8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

Fix several issues in the pins property patterns across DT bindings for
Qualcomm pin controllers.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (7):
      dt-bindings: pinctrl: qcom,milos-tlmm: drop nonexistent gpio167 from pins
      dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent gpio70 from pins
      dt-bindings: pinctrl: qcom,ipq6018: fix the pins pattern range
      dt-bindings: pinctrl: qcom,mdm9607-tlmm: fix the pins pattern range
      dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing parentheses to pins pattern
      dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the pins pattern range
      dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO count

 .../devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml         | 2 +-
 .../devicetree/bindings/pinctrl/qcom,ipq8074-pinctrl.yaml         | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,mdm9607-tlmm.yaml  | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml    | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml  | 8 ++++----
 Documentation/devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml   | 2 +-
 .../bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml           | 2 +-
 7 files changed, 10 insertions(+), 10 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-pinctrl-qcom-pins-pattern-fixes-2b3964b4df84

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

