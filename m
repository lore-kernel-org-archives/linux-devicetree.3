Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914271;
	b=JJAO5lxXBylVJo2tqnqT/C+iYANGSyfvuNKndGc4Gy8Ryw455I89YlHlkCK9dyzKG2kt
	 43gkKSbi5t9kvRy/8RSo29YVkaGE3RHhg2a/WxP8OXxF/dwvhXOU26Yw9dDx/hCW+kdTR
	 8fujqNiN6s2zDERVhSRHRVY56jSUCVoWziDzRgTDu8CLmxdS0osoEAJoghYnRerQu8fyS
	 o3hhvkVH47eSsxSrw9kze64uil8ptSbJX5DZvfv4ZSOsqAu7Bcb2wQ2aToANjIDUNRmF4
	 Yx26Xeg+c2Fow0dRwurBJkIHJ55oZeJIpFjxWDCJdNfZjK5v81IeoqQe2pzAdYtjcNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KY2aZBd5kQy7UjiSj9bX1L6vWNhAn6kAYNAL8QZcqpI=;
	b=cT0mZjf/1GVU4jWVuOqTD0i0jx3doI5Qmd74obH5YkfY8XuzCMB1AE7jQuODf94w5Eia
	 J8djCoHv+Bkb+5LhDS/kghqQ+LytrCLHoRbqdqyw5wPvCzpXmhYQ184e6ew2gXvjLphdS
	 3/P1YP/jgMqs1ZhhFwcrNcu+KEbQkiobNveIbQyDPBx37Oc3eXszVZfZJh5SKsxbAI8YI
	 5ynRuvcPDzx5knw+AbrTvBm742paY4c2AT2yC+pK7Zuzkwy3FyXasZV4BTS//CiipLwaE
	 t3zqfXwB7Rod2HsGyQfrKt+YbA8t1tnlow9tsUgVLRt4Q7/ITDgXRJHN+w6Jj1FkKjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="RwDc/9pr";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NN6D4APs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728C0606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 728C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RwDc/9pr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NN6D4APs
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUcqi2509754
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:51:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KY2aZBd5kQy7UjiSj9bX1L6vWNhAn6kAYNAL8QZcqpI=; b=RwDc/9pr13daLhUX
	ORy8qvAXVCv4zFGJqer0dBX7yxKTumle31osr64W+40ufCUHDlHd62v5NEf6rWsk
	Wlv00U8AULFVVWraceGfCM6HeXrs/RUEiSfWnqjLMUze84kGqWBbfMgcRcOg3s39
	4HT6yaAFkBQ61uflIkQvtI2sEGgvYr/ZYO6j0TGG8zcxopt1WoAchjYusDI0mHRD
	9SyhphlVeboZRU9A3dapsr2iJu8HSwXr04Vca8Q1DbZTnUQE2xoBezbQqXxxDRTq
	z0FWGHbQp1XIiUrJE9Sod1huPilIfYxieGItrLNUf2G6AhYgv3AMtYsTxWU0YZbH
	mZSIQA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1egaha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:51:10 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99edaa71f8fso45058241.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914269; x=1797519069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KY2aZBd5kQy7UjiSj9bX1L6vWNhAn6kAYNAL8QZcqpI=;
        b=NN6D4APsaHL1B6JBmsVoxQ3u9TjhetN8oqlLLA+TQEm6LkChqnFJ+jdh68MqunQqpK
         zvIxAXn4LkZ5EQtCCxVxeAw6s5uJm6pdX8elNlV9cYrP2zMRWJMhpMfBZppn505xy4rI
         OOLixcLaPBxwFk+n2F22o38g0dorJL5XLeTDxRp9wSuhySCrPf6q7qY2Mqhbq5uU5oVf
         hpudF7v00EpJAIvdS1fYBZaysKfl1CPI6SxoYtg/K98LhonqxahxzOcWnFNQBH31/sso
         6msdCakjaup8JAw1hvy3O5kqg82FfoSR7jV51RB8rfFASmv6iSJkLMkTNauriQLCu1D6
         jc0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914269; x=1797519069;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KY2aZBd5kQy7UjiSj9bX1L6vWNhAn6kAYNAL8QZcqpI=;
        b=smvZOQ8/iUxaiGVTHvVKx2B18YcLCHAKVvHKA6isDOn5iQSNTb20a1VbnN47IPGZZv
         rVPUtRoBClDL/CM8jK2wAduqWgqDfbC7EiidW04LaKh1ZWMQCZk0hVGT7AZwGeOobm92
         X/Uq5MK1b91Akgy+KNqp1RbiqMY4vO3IH5GYBFsfsLca4RVTimpr8Xew+1aFF7QmiGBb
         x0Knjonu0UDp+w4uXKr+Qm3ARXPukcQ5LS+kdOKB7KhNR92Wslb+rDjdHitl/pgX4mXo
         6VWZcFbghbK1c+DBIJhybekMYBOCSB35sK5bTizp8YGTDyBoyy/rts4X+DVP4ZfFpxLx
         EOKQ==
X-Forwarded-Encrypted: i=1; AL+hErECc0ee6/ccm6TmPUiux8JYwpotPINUne4qTPwKuKk7MFT1OJF4kevqzJX7dRzqx9qlM0nqqjuoNyHb@vger.kernel.org
X-Gm-Message-State: AB4q+uHPlEpJPyjVkGR+aQocFUVu4hBCvhXVMjCj7ifmPBcIMGwrFCJz
	9+z39EOiwXA5ex0g9uU/88X+7RxuhgmdwN8K7n9sWrQHmJCSD2qv5jswOTn7VbyVfStc2sTM/G2
	wXuX482ScaieFsZuZkQ9fHIYclY8Yl8s1stf+nAJFI+rCSbpjhnHMNL+OXBcS6Inw
X-Gm-Gg: AZFdTZeX0Ut8iXKQqQsaINHAFZnf0HwmjD0afAqQ0xGGuXMZlnU+Bf2+Z5W/4dgtLrD
	zpRXvc85589r4ddGxekUgiSjaCSeRtn/jRKR0QmQfBbkAF9vFqEG1TyNs8Es7cLP4/7IBbiwdx2
	nsfiGCFbWtzReB4nRCZ9xfl9iZsLiKbj2jikLnFEfJMCQREn8VQTLtnkIddznhlNiELo7RaRkz2
	M7ItwhYSbeihDqZ5XAzGaBgArnBr9a0WT65/lLoNQ6Po1BjlfpFNYArM7C/fkN+nGZE7TkNlOHB
	N6R3ty8wwc8qHZGFs9Uejf1iHM6gV4rB4n/0Xt37OzhQZB8OZfYIybqTZr4ZUKZgRWHS73KivJi
	7MSIq/FSDXbw8mN21tzYUP5RUBhStuQ4oYzSt8AOr+GyuK2c5MqmY+LAAtR5HDsPuhx5OzV4=
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3378813137.0.1796914269527;
        Thu, 10 Dec 2026 06:51:09 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3378793137.0.1796914269098;
        Thu, 10 Dec 2026 06:51:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662ee13sm1726829a12.10.2026.12.10.06.51.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:51:07 -0800 (PST)
Message-ID: <0b6625c4-87dc-4311-9b6a-cd8579e3d740@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:51:05 +0100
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
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Add
 touchscreen support
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261210-mahua-t14s-gen7-touchscreen-v2-1-74714a7813af@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-mahua-t14s-gen7-touchscreen-v2-1-74714a7813af@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1abc5e cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Wk1CQfNGwlM1LFcHN2kA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX3aKtVe1Uy/no
 fg6kFGHtGOF9mkQjs4TQCU2AmPI662bmMUHLRXitxFgRkWO8X4v7wtFKQdTQ/NKOXQG8zM+7DGJ
 04sxeUrHsMgGFpqPDHeeG9nNJen6iBs=
X-Proofpoint-ORIG-GUID: ic3p9zOT9To0Rz2EhIvtEAzzO7ZrhM6W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX9TFtnGlRPNKR
 IbIsbz7W+nAaoo4GaPuGYiMvfhXB8VwfDxJ5etcXgo1lLfBClYY3Az7ervPDe7PqWxv9xoHEEgT
 PlkpVyBkX9eAFdXwf8wo0PTHpElUqf735lsGLAv/rho/fl6IZFhohBCphla4s6qYCJ7US6QS+9J
 2S0wJzRNQcJLUYP2u5asluTdjG4hKNzxOtdk8i6xJZ07sk/+XFSAPNtSm5s5KFmT20Zy0ulI+mJ
 Ig2WEcw3qpE96m1ExkRaJya18Y0IiGHrx0jrFr5BRfzH1jtkIbbfHGbrFrS/BfbqFCV3z1lh9gc
 L2k44rGfv6mRvyfjyxOpXwbleZtvLzoC9UnTukkKpEQU+l/QnWPrEhm3Pzsvz5z/rPG5CX6UN7B
 LDhmccDO2sV+BnksLPR7am/CNvwvDsw3RRzKziLsuNddxt9+I9Hxn4qQbktepN9pm9xkoQMyURc
 3P3fPwhyqJREdODeJXQ==
X-Proofpoint-GUID: ic3p9zOT9To0Rz2EhIvtEAzzO7ZrhM6W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

On 12/10/26 3:29 PM, Abel Vesa wrote:
> The touch SKU of the ThinkPad T14s Gen 7 has a Parade TC3408 I2C-HID
> touchscreen at address 0x24 on QUP i2c8. Its interrupt is GPIO 51
> (level, active low) and GPIO 48 is the active-low reset line. It is
> supplied by the misc 3.3V rail and by the 1.8V L15B rail.
> 
> Describe it so the touchscreen works.
> 
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
