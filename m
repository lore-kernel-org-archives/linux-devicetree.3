Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735149;
	b=sI7xK0iezyIUx9BTyFojMMJMEdC/YN/AJ1TUJMpoU7ND8jLujlnjSRkxwTMCL6vbLoTA
	 BBe+xyNnZK6jbDAcUYxaYbAkoweYUgZTLVCNzLIaIDtDFflxIUhSn4VyHy5+nonP38SMc
	 ZKc03kwWxtNdt1RUZp557CcoWQbQlqjUtLcCbXrPb8cd6XaYYGDo4a48nbRbD6Y+qgrJL
	 e+bhlzo2QU5p3HjCZMGM4/pOP469epKe4409uI8yupEkDHE5fiEE6yMKfbFCe9GU8/HF9
	 jymM/lmDCeFFym29rlnqsZw7VoXQam2I8TxqCLkqCUJohYGwSBYkamA1Q+xNjNhK7aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4pY1d/u3rvvWa54+WCws0pyZmIESXdAFOOYIYOrf67Y=;
	b=BOOFMMBSuwaFWbWm3HHR/rzxkbw5Rw/omTlstEkPx/O0iNvfCA23cOIPW7cXUNlcywV6
	 6aE/+GBJH8kGtOVcFQn3+e3BKaY7clKldHgMq+lCAGGy/onEgftsWFo333rMGKwfHa2+x
	 9Hp2XgdSOfsReYz5EXoisChLEoqdsB7d/pjiy9d7tHP+FRZTwm0KUUy6aDkRR7LV9+mO4
	 Wte+pD+9b/GXHdSWakMwprwjqkm58KLph7WRjmpRJea7xHyg8v5jAnmjUaSzb9tjZbb9E
	 hQno5HUR+OV6EqDRRTpx+mC2zb/pcSUBr5V4yogAM/JLD/XJiDX8HAb5r+hLN89t6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtBwOf2F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oe6rXO7E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98EA4606A330
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98EA4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtBwOf2F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oe6rXO7E
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQLBl2188610
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 13:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4pY1d/u3rvvWa54+WCws0pyZmIESXdAFOOYIYOrf67Y=; b=LtBwOf2FXoYh7Oof
	oOk4TyfEeIg1eCVvF1lDbX2EN+RS6ammq3CaeLHYHMZFQ+VJlHUEOypxqn1Boj81
	D7K5cfwjBrZAyt1EAT241gfrW2vnYDrCrkx2bt43KvdnTrBh6daq8zFEH1S6kogN
	BoqsMNF/vqsWSB1XAz1DT0tkL2p+1NI+0kDEdKf9MGcZV+JDvIGsZA4gl2ONtzdk
	p57AMApyywOiHTSXP+4pe0gJKMQ4JECYMHhHNlhxBePTWYvnlhoqArkiCA4IHSdg
	ocf5gkkgxeHuIuMAcxyI4tNz0JJzuOoMVK/9yiKrWLKDYTj62hUq46/osDfx8m4r
	x2G5FA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea9pac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 13:05:47 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so599110b3a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735146; x=1797339946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4pY1d/u3rvvWa54+WCws0pyZmIESXdAFOOYIYOrf67Y=;
        b=Oe6rXO7ExOtkULOn2fbHmTVyIPKXsmHNMwcNnVmCW7DEp6ttk0FFdPKsgE7I9X9s30
         1ilbTu8YknJs9xWJgX7eM4QJMj/+rsmOxA0JrTYgUrQbD9OGwSFNH6+ZjMFrbGKDEduJ
         nounV2kYfQcB/6jD5Le0NPZcV+qmylQuBPTNP8WhRhJU0rMZz8yucpkdQmrPfNjcy4oH
         73euKyx5Zg3B3TQfSD4ut3D+H3TLSUlS/EWWf0N9QuP3pbMbYfxsAs69GmXnTGeR77Oo
         C5Xl4FL2iQqrnLgwlxTgUwUKX2nykqm+pg3xuE+St69bQyeZQjlOI6+P3y19wU4yIwwC
         mlxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735146; x=1797339946;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pY1d/u3rvvWa54+WCws0pyZmIESXdAFOOYIYOrf67Y=;
        b=S3v9RYiedJoMnXNV/8mi44duaUM/P2EtXzSmzfu240unFRpyjEd0E54eiE7IFwmm1D
         Wp8O3ErnbKQimxksKlpIZEi+zvIjAWPFXmJIe8uLNynIo0YE0SJS9qXhKiP7HFccJCHa
         ewcAKDkQ00VoA4XCP9M7vVfegew27KHhz1t5RSKk5F72WL2QgnZlN75eEbUkvaMPjdkM
         IpEu3FG5mX8d4zbWXThswmU5iGYBS+LmSolvTSV5Gegv/ARTUzKncr+8FA/LLtacxi25
         JQRm55MD7O/VPZ5DJHTQmNwy2QwSUc4ZSYVwyn2TfTNfF7nYVGtycCTtx0d7R7zs0pO6
         JuJQ==
X-Forwarded-Encrypted: i=1; AL+hErE5lzGC2lAnbaY1TOpCF31Li2SkP4SRz/kXo6DV62E5xaiO2vYEcjbjJQwiDEEybejFGxDdPMXzxDeS@vger.kernel.org
X-Gm-Message-State: APuU4Z8qq8KVQ0trXmAYUg01rb2bKspN5/zywiznfvUCjKmnh+9mlrGP
	2WBtjnxL1cfPSgqghCzUeuuidQ8uNeZHYseH/PaxVEJhhkTk/XtaogiBHXaIVvwQ7ehziY1MoPs
	cnCbOy0JaErTXY0xOgEKg3I6PjQuclKMdAy4YklRk9IGqcpp4IL/XYaIJrDuGERI8
X-Gm-Gg: AZFdTZdPeYGBU6fad+kNfM5z29iy2NgTP4guCkSeLHHjDro3AoRIQ6xwcVRA3I+Rzf/
	g9kQvnt5klrsItWx+dwIAxRvlAAA3fVUbS1rxJtzxqBc/N2VUAta/Xv7RRDsHe0i5Pmbtyy7Cru
	ZmKfmAh1GrDJbcPFT/LOiH6KFx/rdMt9VOt4f1Fim0IDZTkHH6feyEMwAysXhDo6rW4zCJ1gfAh
	xFXU8J3tBTdpJICCAlQmXyyXLb/ZsWAiOHJvr2NFs17RbVWGf77AQLp1MWhVW7zr6kJK6ueaRoi
	yxkee/YtNU5xfWN8TfSrUody+lujNvAlcchd50ipTKqOb2BGXBA/TlPaAeEwYedcFfGDVXkvIiO
	2dAoJlJwVN7ZEpWkXPS+AiOdvDFaW5qmb3EL1jlVzKZ/eX1saVMZGXfZm6oJZ+yr564Hki5pzFi
	b0iEJK
X-Received: by 2002:a05:6a00:301f:b0:8e0:6731:e686 with SMTP id d2e1a72fcca58-8e06731e7dcmr7610602b3a.38.1796735146005;
        Tue, 08 Dec 2026 05:05:46 -0800 (PST)
X-Received: by 2002:a05:6a00:301f:b0:8e0:6731:e686 with SMTP id d2e1a72fcca58-8e06731e7dcmr7610516b3a.38.1796735144783;
        Tue, 08 Dec 2026 05:05:44 -0800 (PST)
Received: from [192.168.1.9] ([106.222.232.26])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0d48f9ddcsm4359375b3a.53.2026.12.08.05.05.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:05:44 -0800 (PST)
Message-ID: <f90923b1-4e61-4dd6-9069-5f7bcdfb0904@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 18:35:39 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Add SPI3 QUP core
 bandwidth OPP
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, mukesh.savaliya@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261025-qcs6490-spi3-opp-table-v1-1-d0e0be6ed1b7@oss.qualcomm.com>
 <2e928aaf-0659-4bc2-b6f7-e2a0a5e8d3f1@oss.qualcomm.com>
 <b1097812-c7e8-4c02-9fbe-f95890425917@oss.qualcomm.com>
 <axMQPgprfD2-xKIT@zenbook>
Content-Language: en-US
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
In-Reply-To: <axMQPgprfD2-xKIT@zenbook>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX1sHk2SM+fSlp
 XKbuZb4QHG0LJjxvF0eA3BremyGiwTxYSKYMwwTViTxa/m3RYL98SylhjnRkhTMZeNWAhvSXo7J
 W1jpZDQ23xtAttjok8XB9UMLD0qkXEHaLoWryTHj4kGlG7ovxJOCQLfGXBujNXv6LIUyCQdTnmh
 g1YuTUyizUBPDjsxJMfMDLCjNeSSmGJvXae7Eac4Wl97x5C46ME37crfpplxizqtXCnBm7vyb8W
 zlUaq8HINw7jmwwMAZYwm0OKhvnZGuvYuTRm91PoCPred7/h1N9SqDQKJ9I+MaE8+cEQM37EZzV
 iyaWwBLAVCkDsPOPm/jqten+UaN3cDdu5qSw2RIEOoUeXvV8hQslmH52UHF4O4czl0HnC3wHiFj
 DHj9osEkNjaNl6WFvtvQ9654nmUG1mVNsdWlZvsSKZWEAiGiKaYF2SJEz86YSq80Wh0M3CB3ooW
 oICRztiQ93kc6Inh4jw==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b1800ab cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=NxfvnvK+/v+XDMYcam+ZmA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=iAxe8i1dHaof_JN7agMA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX1x28Djd1wjx8
 VccM040sCY5r8JkV/yP61oVLZrpt4C1pODBCd1m9bFxfQiMponZyceSL8bhSkK440Q3y0L8/Lww
 boBsFBfbt6pYe8veZE8vC9Xdgq29yS0=
X-Proofpoint-ORIG-GUID: ZELnaZjiMW5CFyakJC9YB2jZ0nLuUxT7
X-Proofpoint-GUID: ZELnaZjiMW5CFyakJC9YB2jZ0nLuUxT7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045



On 12/5/2026 12:42 AM, Bjorn Andersson wrote:
> On Tue, Oct 27, 2026 at 06:18:50PM +0530, Viken Dadhaniya wrote:
>>
>>
>> On 10/26/2026 6:19 PM, Konrad Dybcio wrote:
>>> On 10/25/26 2:43 PM, Viken Dadhaniya wrote:
>>>> Short SPI transfers are sensitive to the bandwidth available on the QUP
>>>> core interconnect path. An insufficient vote delays Serial Engine
>>>> register and FIFO accesses, increasing command-dispatch latency.
>>>>
>>>> Add a dedicated SPI3 OPP table with the valid 75 MHz and 100 MHz
>>>> source-clock and RPMh power-domain OPPs. Add a 100000 kBps average and
>>>> peak vote for the QUP core interconnect path. This improves MCP2518FD CAN
>>>> payload throughput by approximately 38%.
>>>>
>>>> Limit the vote to SPI3 on RB3Gen2, where it serves the MCP2518FD CAN
>>>> controller and its frequent short SPI transfers. Other QUP/SPI instances
>>>> do not require this vote, so avoid raising their interconnect bandwidth
>>>> unnecessarily.
>>>
>>> You can solve the general problem OR you can do what this and
>>> create more work down the line. What if I connect a MCP2518FD
>>> on SPI4? SPI5? SPI6?
>>>
>>> Konrad
>>
>> I understand the concern about supporting this on other SPI instances.
>> Moving the MCP2518FD would require a board wiring change and corresponding
>> DT updates, which could include its bandwidth requirement. On RB3Gen2,
>> it is connected to SPI3, so this patch scopes the vote to that instance.
>> Other tested SPI clients do not have KPI issues, which is why I kept
>> this change specific to the current board configuration.
> 
> But the opp-table defines the acceptable frequencies on the bus and map
> these to bandwidth and rail requirements.
> 
> Is this really a property of the particular PCB? Isn't this a property
> of kodiak itself - while the selection of which frequency to operate on
> is board specific.
> 
> Regards,
> Bjorn

Thanks for the question. The common Kodiak QUP OPP table already
describes the supported source-clock frequencies and their rail
requirements.

This change adds a QUP-core interconnect bandwidth vote specifically for
the RB3Gen2 SPI3 MCP2518FD use case. We observed a CAN throughput KPI
issue with its frequent short SPI transfers; the 100000 kBps vote reduces
Serial Engine command-dispatch latency and improves payload throughput by
approximately 38%.

We have not observed an equivalent KPI requirement for the other Kodiak
SPI instances or their currently connected peripherals. Therefore, adding
this vote to the common Kodiak QUP OPP table would raise bandwidth for all
QUP clients without a demonstrated need.

Since MCP2518FD is connected to SPI3 on RB3Gen2, the board-local SPI3 OPP
table scopes this workload-specific bandwidth requirement to that
instance.

Regards,
Viken

