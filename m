Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492507;
	b=kXD4PTJ7QexMYEGD9U5UEkl4oGeRkYZrut64P7uMAr5/EGRK88Jq3TVxIz6DhtI38Vaj
	 Ez3+qnFrqMZhpZKDweJT8h2Kz9NsBupkdA1hmZ4gTtPmFgq5N3fSnk8WffqIi8sCY1AAo
	 hNVXgixq0w5g660qPhL1vhKoZgUyDkVJWhRbhTH6h5lr7K+CBNd8CfH4m8FfTxRQ40tJg
	 5AD9YcehGtwylGgkDwhYJmlhPHrJknS5T1mcyqpE/u0Omvn4mzqBk4QJbs7VZrsFvlrzQ
	 jBzLzLxN3byRpK3kks766nYUrtknq5Q8wkBb95G9Eb+8azcJtP8p/HfWhLmPU0NH1Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=VwgEBLPlpNUJ4ijYs9od9zYjk87W4YwhylRaeXJ7aUat3XwBIQYhUZh+Ht8YftSOzB33
	 TpjRfDfvCWve4GceXSHCbSycIrLZiUK6zO9nYB4pFwY79OFguxj0F/LjLhfus8yHA6q3H
	 2c5kwxXoD6y5Hj5DJ/SaWpjHxvP7KhVq6NUbot+HUXgUkN5PY6D0Iwwt/ACksCV4yssTZ
	 1gDmjgyOkbwr8YKtYfNIAGb+GQYZiLRvD1wZPbS3PzqnT1tGUj5B96HAIN6oD+AVvVRHg
	 618hEkEGGFRrp4YjZ4j/OqldWHz84cfKGGrIycSRI9av5n3uVy1UbJsuDrvUQaveWiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YeRrWtsE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dJkwPzTT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50098606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50098606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YeRrWtsE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dJkwPzTT
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bbjh3029235
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:28:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:message-id
	:mime-version:to; s=qcppdkim1; bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5
	NMpJWZG3hSuFU=; b=YeRrWtsEruQ4NiLhdBpMhUpxQIAUcUZQPqydNny25gqwNc
	cuk3Atho7s1RaBX4KkcmvB0ZDQpTaQQNAI+Fr/3WieGHnxg5LNdAyUhd292EKLyu
	3vsKgtSQDxX1hEGzAH3vp8m4IpuA2jFjMfgiIzOfmiHm0cTa5ENnQBPFbcJ0LghO
	mo5sXS3grvlzYI2/5nFjfoTP4VhabYPOzFqekv91ku/2T4/h2kLSC0qs+1Cg64cw
	SU1mj13Sca5Z+VsGJf2lpey5uBBF0S4U70qzducDHVDwxsRhssXMrwqES04wH6Ez
	o4TKbgozLNv/VwNtIdN1d6brlJAcHAeUL8cMHJNg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01caqgm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:28:26 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so662742eec.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 23:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492505; x=1798097305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:to:content-language
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
        b=dJkwPzTTs11IjsjS+qfRXcUbX425czxJBHNjrFq9nCtG6qtpv0qWnxIW+IDph/ndqJ
         fKeX19Xbg4AaRE8t/hZz4qOxCD6E3XzVdQUy8v+6hDBpktUoN6n+XikVPWWY1rKNzDp4
         0AOPFqwuom/AG5A8iWaZEUy6GKf5/QgeztKuo2Etu02RxQ1U0RUISRgCfztaowM9nmZn
         +csG34FNROC4KsB11rK+bpvMDVdYBIaJJM89Z2RBuC+v3/jcTTwbXLZ5v9DjJp/wtdBp
         VqtPYn57VTtLmo4xKSCr30Hz1Im7cTUyd3brtRFjwGdW7+D7sCZpR4tpX4Ofcd/YmoE9
         X3Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492505; x=1798097305;
        h=content-transfer-encoding:content-type:from:to:content-language
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
        b=shIfpmO9bLLJQDS5yfiXfPIKKyvymfCoLUCWxhaGJOdAmHZ7iD30F6LQu+vSotFAyr
         M7+C+58ORG/5mwjGVgT0xGeETLDrz2vl+Cb/Pxi88fy3r3Hjj2R5FI/gTNBmTcl/FQkE
         HkmDPxb3ybpYrY/b31XBJVfoxb570LnOj1sN3hbnprMKMfMWfrboBdYgmQuIwIvYTfck
         lD/qJANWLnL1v6IFepI4LsGAanjZYGdEDLzXDzGZ2+pb2RjSRtiRAn6gDuMe0gikzZA0
         0oRqiG0Jo77vVQiRj4EwyxuTe7cS879Gm8YJe2JjCwNHuTkeWARN5fbwDqwIpSpbNrGI
         J2/w==
X-Gm-Message-State: AB4q+uENoJLiT/Kc51JYpncbVMUkesKxE5x/n8V4s4b7fdk58WBoAHrp
	jnH5XUYCADaBqXYnnE4Gli5XHospaTGYdiMQbubNhD1mr8NS2siekJU1LgtIcaikSJvh53IpuA6
	V6hxUW1aBmq5MksFbPN5qqNRI6x5ajjPxzXrT31ziZCnmZFMxUFs41W8PIJxG1iul8n30bRg=
X-Gm-Gg: AZFdTZe7x3ODx+WLR0CdeyzsS1EXem79oI/6YQMwBRkzmgXWihCoTfNbG/Y9X/hkrwV
	ClYgdOi/gkIm7ysmObPONDNc7CWQX8WnxeBm9S+ybdSYANvDLmyqIr0DJCS/mTXFmM/JgQtN3vA
	DcorqkVUihTwuuqFg5279niZkD4sPtY3MAfLRo/v57iOneGU3KZ+f5jm0C5Ua1G55XrFnAZTiLt
	fT+xpAnMhWZBI7VoUqgo5jICE/zmitGvCqLcBp4qlLq1AlJKgsLY5H3ZJRy27wFmIJd1tC/d+OY
	aGkkYX5Snemq4Q1MDRUzF7NZ/bi0ApTeWDQGEK0OM941YePnafHNZSXDu1OMDecSWl1NVrOoyv7
	ZgDI/7mcR8LOn52CAhmVbUOYGcOLyo581PyAf38CfUZbOWSLguznlEEHfpnX5ATXu3MxnXCnuRc
	89eCV8fa9d9Pal0w==
X-Received: by 2002:a05:7300:4346:b0:38a:37aa:43dd with SMTP id 5a478bee46e88-38a72668f64mr1285255eec.20.1797492505191;
        Wed, 16 Dec 2026 23:28:25 -0800 (PST)
X-Received: by 2002:a05:7300:4346:b0:38a:37aa:43dd with SMTP id 5a478bee46e88-38a72668f64mr1285218eec.20.1797492504640;
        Wed, 16 Dec 2026 23:28:24 -0800 (PST)
Received: from [10.218.24.172] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9ee9sm17762686eec.7.2026.12.16.23.28.23
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:28:24 -0800 (PST)
Message-ID: <9f655e9a-b5bc-4163-80e2-e40f8bd74f38@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:58:21 +0530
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
Content-Language: en-US
To: devicetree@vger.kernel.org
From: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: hEB7_dkBbI-Dx97Xvvj4YyqTpCqqUdny
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b238f1a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=s5jvgZ67dGcA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=tclcd6dtLQvEqt9_mmAA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX+pydPz3anCCF
 +3x9AWpJ6AztJEQdSVz2DAoyiOtpnsk3Hgv4w1wJzTApLuFvyoQcOKW+I3Gqgv5EKoGiHqaNcHQ
 uyQq7/t8wUA/rge357NSY7UvzbdBAlU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfXxoKPOIFWtUsL
 fZfJhj7ABRpRyork+S2ajbGXQTDaQNihraML06Yz/fgI+G2NffGbRSgLdWM7YE4LbXGm88qZTTg
 asye/B56ceL2DHh0jfpeQ5DQ9nSiIyUlc/KtsJrpmuoyxaUxjvt0C2uJE+7wVGKU3HaN7sEoOe+
 On1PlXTJqEbpa3uJe0V2CYYqT6aXgj2KjR8orNWnomGKBcAFBoultY97j0RMMek49X61zrwR0Qs
 n+RUE7x1NWkW7y4R9BdWr97L3cNCQBSalXUcuFRBViTD9QCdVvryMevKwEnWSBLPQfa8t13qa8b
 tfS5NNFN9379ad/65dcfcfHkOKW9P1fuhdzvm1lp+wervhc7MBHd6dCqAFYyvBeDBDR+ng52gNw
 MobsMpJVmN54kunar3emg5lvXdfcnuEvpneS7pkEX4zhA4W/oGzSaP2n5vBQwKpUEdkn9sZJtFb
 XZJoy6hbIqIhX+xqSWw==
X-Proofpoint-ORIG-GUID: hEB7_dkBbI-Dx97Xvvj4YyqTpCqqUdny
X-Proofpoint-Virus-Version: 
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170029

